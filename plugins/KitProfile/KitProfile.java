package kitpvp;

import java.sql.*;
import java.util.*;
import java.util.logging.Level;
import org.bukkit.command.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.entity.Player;
import org.bukkit.Bukkit;
import org.bukkit.NamespacedKey;
import org.bukkit.advancement.Advancement;
import org.bukkit.advancement.AdvancementProgress;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.event.ClickEvent;
import static net.kyori.adventure.text.format.NamedTextColor.*;

public final class KitProfile extends JavaPlugin {
    private Profiles profiles;
    private final List<Profiles.Goal> goals = new ArrayList<>();
    private final List<String> items = new ArrayList<>();

    @Override public void onEnable() {
        saveDefaultConfig();
        items.addAll(getConfig().getStringList("items"));
        var section = Objects.requireNonNull(getConfig().getConfigurationSection("achievements"));
        for (String id : section.getKeys(false)) {
            var g = Objects.requireNonNull(section.getConfigurationSection(id));
            goals.add(new Profiles.Goal(id,g.getString("event",""),g.getString("scope",""),
                g.getInt("target"),g.getStringList("rewards"),g.getStringList("commands")));
        }
        try {
            Class.forName("org.sqlite.JDBC");
            profiles = new Profiles("jdbc:sqlite:" + getDataFolder().toPath().resolve("profiles.db"),
                new HashSet<>(items),goals,
                cmd -> getServer().getScheduler().runTask(this,
                    () -> getServer().dispatchCommand(getServer().getConsoleSender(), cmd)));
        } catch (Exception e) { throw new IllegalStateException("Cannot open profiles",e); }
        // 自动发现数据包里所有 kitpvp:profile/* 成就，加事件只改数据包，不用改这里
        for (var it = Bukkit.advancementIterator(); it.hasNext(); ) {
            NamespacedKey k = it.next().getKey();
            if ("kitpvp".equals(k.getNamespace()) && k.getKey().startsWith("profile/")) hookKeys.add(k);
        }
        for (String row : getConfig().getStringList("trims")) {
            String[] f = row.split("\\|", -1);
            if (f.length >= 3) skins.put(f[0], new Skin(f[1], f[2], f.length > 3 ? f[3] : ""));
        }
        for (String row : getConfig().getStringList("kits")) {
            String[] f = row.split("\\|", -1);
            if (f.length == 2) try { kitIds.put(f[0], Integer.parseInt(f[1].trim())); } catch (NumberFormatException ignored) {}
        }
        budget = 0;
        for (var e : skins.entrySet()) {
            var s = e.getValue();
            boolean ok = org.bukkit.Registry.TRIM_MATERIAL.get(NamespacedKey.minecraft(s.material())) != null
                      && org.bukkit.Registry.TRIM_PATTERN.get(NamespacedKey.minecraft(s.pattern())) != null;
            getLogger().info("纹饰检查 " + e.getKey() + " -> " + s.material() + "/" + s.pattern()
                + (s.head().isEmpty() ? "" : " + 头颅:" + s.head()) + (ok ? " ✓" : " ✗ 解析不了"));
        }
        getLogger().info("个性化目录：外观 " + items.size() + " 件，成就 " + goals.size()
            + " 条，皮肤纹饰 " + skins.size() + " 套，职业映射 " + kitIds.size() + " 个");
        getServer().getScheduler().runTaskTimer(this, this::poll, 20L, 10L);
        // 甲胄可能在对局里被重新发放，定期复核一次皮肤
        getServer().getScheduler().runTaskTimer(this, this::refreshSkins, 100L, 40L);
    }


    // 数据包用 advancement grant 触发：kitpvp:profile/begin|life|end、kitpvp:profile/ev/<事件>。
    // 这里轮询检测而不是监听 PlayerAdvancementDoneEvent——没有 display 的成就不会派发那个事件。
    // 每次处理完都撤销判据，所以同一个成就可以反复触发。
    private final List<NamespacedKey> hookKeys = new ArrayList<>();
    private final Map<String, Skin> skins = new HashMap<>();
    private final Map<String, Integer> kitIds = new HashMap<>();
    private int budget;

    private void poll() {
        if (hookKeys.isEmpty()) return;
        for (Player p : getServer().getOnlinePlayers()) {
            for (NamespacedKey key : hookKeys) {
                Advancement adv = Bukkit.getAdvancement(key);
                if (adv == null) continue;
                AdvancementProgress ap = p.getAdvancementProgress(adv);
                if (!ap.isDone()) continue;
                for (String c : new ArrayList<>(ap.getAwardedCriteria())) ap.revokeCriteria(c);
                handle(p.getUniqueId(), key.getKey());
            }
        }
    }

    private void handle(UUID u, String path) {
        String rest = path.substring("profile/".length());
        try {
            switch (rest) {
                // 开局总是重开一局：上次结算时玩家若离线，内存里的旧局会残留，这里一并清掉
                case "begin" -> {
                    profiles.run(u, "begin", "");
                    Player p = getServer().getPlayer(u);
                    if (p != null) applySkin(p);
                }
                case "life" -> profiles.run(u, "life", "");
                case "refresh" -> {
                    Player p = getServer().getPlayer(u);
                    if (p != null) applySkin(p);
                }
                case "end" -> { if (profiles.active(u)) profiles.run(u, "end", ""); }
                default -> {
                    if (!rest.startsWith("ev/")) return;
                    String ev = rest.substring(3);
                    if (ev.startsWith("win_kit_")) {
                        if (profiles.active(u)) profiles.winKit(u, ev.substring("win_kit_".length()));
                    } else if (profiles.active(u)) profiles.run(u, "event", ev);
                }
            }
        } catch (SQLException e) {
            if (budget++ % 20 == 0) getLogger().log(Level.WARNING, "Profile hook " + rest + " " + u, e);
        } catch (IllegalArgumentException e) { /* 不在对局中或未知事件，忽略 */ }
    }

    @Override public void onDisable() {
        try { if (profiles != null) profiles.close(); }
        catch (SQLException e) { getLogger().log(Level.SEVERE,"Closing profiles",e); }
    }

    @Override public boolean onCommand(CommandSender sender,Command command,String label,String[] args) {
        Player player = asPlayer(sender);
        if (command.getName().equals("personal")) {
            if (player == null) return true;
            try { menu(player,args); }
            catch (SQLException e) {
                getLogger().log(Level.SEVERE,"Personal menu",e);
                player.sendMessage("暂时无法读取个性化存档。");
            }
            return true;
        }
        if (!sender.hasPermission("kitprofile.admin")) return true;
        if (args.length == 0) return false;
        // /kitprofile apply <玩家>：手动重套一次皮肤（排查用）
        if (args[0].equals("apply")) {
            if (args.length != 2) return false;
            Player target = getServer().getPlayerExact(args[1]);
            if (target == null) { sender.sendMessage("玩家不在线"); return true; }
            applySkin(target);
            sender.sendMessage("已重套皮肤：" + target.getName());
            return true;
        }
        // /kitprofile progress <玩家> <成就id> <数值>：直接把某条成就的进度写到指定值（够了就发奖）
        if (args[0].equals("progress")) {
            if (args.length != 4) return false;
            try {
                var online = getServer().getPlayerExact(args[1]);
                UUID u = online == null ? UUID.fromString(args[1]) : online.getUniqueId();
                sender.sendMessage(profiles.setProgress(u, args[2], Integer.parseInt(args[3])));
            } catch (NumberFormatException e) {
                sender.sendMessage("KitProfile: 进度必须是整数");
            } catch (IllegalArgumentException e) {
                sender.sendMessage("KitProfile: " + e.getMessage());
            } catch (SQLException e) {
                getLogger().log(Level.SEVERE,"Profile progress failed",e);
                sender.sendMessage("KitProfile storage error");
            }
            return true;
        }
        if (args.length != (Set.of("begin","end","life","show").contains(args[0]) ? 2 : 3)) return false;
        try {
            var online = getServer().getPlayerExact(args[1]);
            UUID u = online == null ? UUID.fromString(args[1]) : online.getUniqueId();
            sender.sendMessage(profiles.run(u,args[0],args.length==3 ? args[2] : ""));
        } catch (IllegalArgumentException e) { sender.sendMessage("KitProfile: " + e.getMessage()); }
        catch (SQLException e) {
            getLogger().log(Level.SEVERE,"Profile operation failed",e);
            sender.sendMessage("KitProfile storage error");
        }
        return true;
    }

    /* 控制台 /execute as <玩家> 也能把菜单发给那个人，方便测试与后台排查 */
    private Player asPlayer(CommandSender sender) {
        if (sender instanceof Player p) return p;
        if (sender instanceof org.bukkit.command.ProxiedCommandSender proxy
                && proxy.getCallee() instanceof Player p) return p;
        return null;
    }

    private void refreshSkins() {
        for (Player p : getServer().getOnlinePlayers()) applySkin(p);
    }

    // ---------- 职业皮肤：按 盔甲纹饰 套用 ----------
    record Skin(String material, String pattern, String head) {}

    private int kitScore(Player p) {
        var obj = getServer().getScoreboardManager().getMainScoreboard().getObjective("kitpvp.kit");
        return obj == null ? -1 : obj.getScore(p.getName()).getScore();
    }

    /* 只给「当前职业」对应的那套皮肤上纹饰；纹饰由 config 的 trims 表指定 */
    private final Map<UUID,String> skinState = new HashMap<>();

    void applySkin(Player p) {
        try {
            var selected = profiles.selected(p.getUniqueId());
            int kit = kitScore(p);
            StringBuilder state = new StringBuilder("kit=" + kit);
            for (var entry : selected.entrySet()) {
                String slot = entry.getKey();
                if (!slot.startsWith("skin.")) continue;
                String kitKey = slot.substring("skin.".length());
                Integer id = kitIds.get(kitKey);
                state.append(" ").append(kitKey).append("->").append(entry.getValue())
                     .append(id == null ? "(无职业映射)" : (id.intValue() == kit ? "(匹配)" : "(id=" + id + ")"));
                if (id == null || id.intValue() != kit) continue;
                Skin s = skins.get(entry.getValue());
                if (s == null) { state.append("(无纹饰配置)"); continue; }
                applyTrim(p, s);
            }
            String now = state.toString();
            if (!now.equals(skinState.put(p.getUniqueId(), now)))
                getLogger().info("皮肤判定 " + p.getName() + ": " + now);
        } catch (SQLException e) {
            getLogger().log(Level.WARNING, "applySkin " + p.getName(), e);
        }
    }

    private void applyTrim(Player p, Skin s) {
        var inv = p.getInventory();
        boolean head = s.head() != null && !s.head().isEmpty();
        if (head) {
            var skull = new org.bukkit.inventory.ItemStack(org.bukkit.Material.PLAYER_HEAD);
            var meta = skull.getItemMeta();
            meta.displayName(Component.text(s.head(), RED,
                net.kyori.adventure.text.format.TextDecoration.BOLD));
            meta.lore(List.of(Component.text("金牌店长", GOLD)));
            skull.setItemMeta(meta);
            inv.setHelmet(skull);
        }
        var tm = org.bukkit.Registry.TRIM_MATERIAL.get(NamespacedKey.minecraft(s.material()));
        var tp = org.bukkit.Registry.TRIM_PATTERN.get(NamespacedKey.minecraft(s.pattern()));
        if (tm == null || tp == null) {
            getLogger().warning("未知纹饰: " + s.material() + "/" + s.pattern());
            return;
        }
        if (!head) inv.setHelmet(trimmed(inv.getHelmet(), tm, tp));
        inv.setChestplate(trimmed(inv.getChestplate(), tm, tp));
        inv.setLeggings(trimmed(inv.getLeggings(), tm, tp));
        inv.setBoots(trimmed(inv.getBoots(), tm, tp));
    }

    private org.bukkit.inventory.ItemStack trimmed(org.bukkit.inventory.ItemStack item,
            org.bukkit.inventory.meta.trim.TrimMaterial tm,
            org.bukkit.inventory.meta.trim.TrimPattern tp) {
        if (item == null || item.getType().isAir()) return item;
        var meta = item.getItemMeta();
        if (!(meta instanceof org.bukkit.inventory.meta.ArmorMeta armor)) return item;
        armor.setTrim(new org.bukkit.inventory.meta.trim.ArmorTrim(tm, tp));
        item.setItemMeta(armor);
        return item;
    }

    private Component link(String text,String cmd) {
        return Component.text("[ " + text + " ]",AQUA).clickEvent(ClickEvent.runCommand(cmd));
    }
    private String name(String id) { return getConfig().getString("names."+id,id); }
    private String goalName(Profiles.Goal g) {
        return getConfig().getString("achievements."+g.id()+".name",g.id());
    }
    private void menu(Player p,String[] args) throws SQLException {
        UUID u=p.getUniqueId();
        String tab=args.length==0 ? "" : args[0];
        String title=switch(tab) {
            case "skin" -> "职业皮肤";
            case "title" -> "称号";
            case "effect" -> "大厅特效";
            case "goals" -> "成就";
            default -> "";
        };
        if (title.isEmpty()) {
            p.sendMessage(Component.text("═══════ 个性化 ═══════",GOLD));
            p.sendMessage(link("音乐盒","/musicbox").append(Component.text("  试听或选择胜利音乐",GRAY)));
            p.sendMessage(link("职业皮肤","/personal skin"));
            p.sendMessage(link("称号","/personal title"));
            p.sendMessage(link("大厅特效","/personal effect"));
            p.sendMessage(link("成就","/personal goals").append(Component.text("  查看进度和解锁条件",GRAY)));
            p.sendMessage(link("返回大厅菜单","/function kitpvp:lobby/menu"));
            return;
        }
        String base="/personal "+tab;
        int page=0;
        if (args.length>1) {
            try { page=Math.max(0,Integer.parseInt(args[1])); }
            catch (NumberFormatException ignored) { return; }
        }
        var list=items.stream().filter(i->i.startsWith(tab+".")).toList();
        boolean achievements=tab.equals("goals");
        int size=achievements ? goals.size() : list.size();
        int last=Math.max(0,(size-1)/6);
        page=Math.min(page,last);
        if (!achievements && args.length==4 && list.contains(args[2])) {
            String item=args[2], slot=Profiles.slot(item);
            if (!profiles.owns(u,item)) { p.sendMessage("尚未解锁。"); return; }
            if ("clear".equals(args[3]) && item.equals(profiles.selected(u).get(slot))) profiles.run(u,"clear",slot);
            if ("equip".equals(args[3])) profiles.run(u,"equip",item);
            applySkin(p);
        }
        p.sendMessage(Component.text("◇ "+title+"   "+(page+1)+" / "+(last+1),GOLD));
        if (size==0) p.sendMessage(Component.text("暂无"+title+"，敬请期待。",GRAY));
        var selected=profiles.selected(u);
        for(int i=page*6;i<Math.min(size,page*6+6);i++) {
            if (achievements) {
                var g=goals.get(i);
                int n=profiles.progress(u,g.id());
                String desc=getConfig().getString("achievements."+g.id()+".description",g.event());
                p.sendMessage(Component.text(goalName(g)+"  "+n+"/"+g.target(),n>=g.target()?GREEN:GOLD)
                    .append(Component.text("  "+desc,GRAY)));
                p.sendMessage(Component.text("  奖励 · "+String.join("、",g.rewards().stream().map(this::name).toList()),AQUA));
            } else {
                String item=list.get(i);
                boolean on=selected.containsValue(item);
                if (profiles.owns(u,item)) {
                    p.sendMessage(Component.text((on?"◆ ":"◇ ")+name(item)+"  ",on?GREEN:WHITE)
                        .append(link(on?"恢复默认":"装备",base+" "+page+" "+item+(on?" clear":" equip"))));
                } else {
                    var sources=goals.stream().filter(g->g.rewards().contains(item)).toList();
                    p.sendMessage(Component.text("未解锁 · "+name(item)+"  ",GRAY).append(sources.isEmpty()
                        ? Component.text(getConfig().getString("hints."+item,"活动赠送"),GRAY)
                        : link(String.join(" / ",sources.stream().map(this::goalName).toList()),
                            "/personal goals "+(goals.indexOf(sources.get(0))/6))));
                }
            }
        }
        Component nav=link("返回个性化","/personal");
        if(page>0) nav=nav.append(Component.text("  ")).append(link("上一页",base+" "+(page-1)));
        if(page<last) nav=nav.append(Component.text("  ")).append(link("下一页",base+" "+(page+1)));
        p.sendMessage(nav);
    }
}
