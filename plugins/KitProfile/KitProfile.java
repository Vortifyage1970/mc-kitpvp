package kitpvp;

import java.sql.*;
import java.util.*;
import java.util.logging.Level;
import org.bukkit.command.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.entity.Player;
import org.bukkit.Bukkit;
import org.bukkit.NamespacedKey;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.event.ClickEvent;
import static net.kyori.adventure.text.format.NamedTextColor.*;

public final class KitProfile extends JavaPlugin implements org.bukkit.event.Listener {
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
                this::awarded);
        } catch (Exception e) { throw new IllegalStateException("Cannot open profiles",e); }
        Bukkit.getPluginManager().registerEvents(this,this);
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
        for (Player p : Bukkit.getOnlinePlayers()) refresh(p);
    }

    private final Map<String,Skin> skins = new HashMap<>();
    private final Map<String,Integer> kitIds = new HashMap<>();
    private int budget;

    // Consume impossible criteria synchronously, including repeated grants in one tick.
    @org.bukkit.event.EventHandler(ignoreCancelled=true)
    public void criterion(com.destroystokyo.paper.event.player.PlayerAdvancementCriterionGrantEvent e) {
        NamespacedKey key=e.getAdvancement().getKey();
        if (!key.getNamespace().equals("kitpvp") || !key.getKey().startsWith("profile/")) return;
        e.setCancelled(true);
        handle(e.getPlayer().getUniqueId(),key.getKey());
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
                    if (ev.equals("match_win") && titles.containsKey(u)) {
                        Player winner=Bukkit.getPlayer(u);
                        if (winner!=null) winner.addScoreboardTag("kitpvp.titled");
                        if (winner!=null) for (Player v:Bukkit.getOnlinePlayers())
                            if (!v.getScoreboardTags().contains("kitpvp.in_pve"))
                                v.sendMessage(Component.text("[胜利] ",GOLD).append(titles.get(u))
                                    .append(Component.text(winner.getName()+" 赢了！",YELLOW)));
                    }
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
        for (Player p:Bukkit.getOnlinePlayers()) {
            p.removeScoreboardTag("kitpvp.titled");
            for (String item:skins.keySet()) p.removeScoreboardTag("kitpvp."+item);
            if (titles.containsKey(p.getUniqueId())) p.playerListName(null);
        }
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
            refresh(target);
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
            Player target=Bukkit.getPlayer(u);
            if (target!=null && !args[0].equals("show")) refresh(target);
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

    private final Map<UUID,Map<String,String>> cache=new HashMap<>();
    private final Map<UUID,Component> titles=new java.util.concurrent.ConcurrentHashMap<>();
    private final Set<UUID> hats=new HashSet<>();
    private final Set<UUID> queued=new HashSet<>();
    record Skin(String material,String pattern,String head) {}

    private void refresh(Player p) {
        UUID u=p.getUniqueId();
        try { cache.put(u,profiles.selected(u)); }
        catch (SQLException e) { getLogger().log(Level.WARNING,"Profile read",e); return; }
        for (String item:skins.keySet()) {
            String tag="kitpvp."+item;
            if (cache.get(u).containsValue(item)) p.addScoreboardTag(tag);
            else p.removeScoreboardTag(tag);
        }
        String id=cache.get(u).get("title");
        if (id==null) {
            if (titles.remove(u)!=null) p.playerListName(null);
            p.removeScoreboardTag("kitpvp.titled");
        } else {
            String group=goals.stream().filter(g->g.rewards().contains(id)).map(this::group).findFirst().orElse("a");
            Component badge=Component.text("「"+name(id)+"」",group.equals("p")?AQUA:group.equals("b")?LIGHT_PURPLE:GOLD);
            titles.put(u,badge);
            p.playerListName(badge.append(Component.text(p.getName(),WHITE)));

        }
        applySkin(p);
    }

    @org.bukkit.event.EventHandler
    public void join(org.bukkit.event.player.PlayerJoinEvent e) {
        Player p=e.getPlayer();
        for (var it=Bukkit.advancementIterator();it.hasNext();) {
            var a=it.next();
            if (!a.getKey().toString().startsWith("kitpvp:profile/")) continue;
            var ap=p.getAdvancementProgress(a);
            for (String c : List.copyOf(ap.getAwardedCriteria())) ap.revokeCriteria(c);
        }
        refresh(p);
    }
    @org.bukkit.event.EventHandler
    public void quit(org.bukkit.event.player.PlayerQuitEvent e) {
        UUID u=e.getPlayer().getUniqueId();
        cache.remove(u); titles.remove(u); hats.remove(u);
        e.getPlayer().removeScoreboardTag("kitpvp.titled");
        for (String item:skins.keySet()) e.getPlayer().removeScoreboardTag("kitpvp."+item);
    }
    @org.bukkit.event.EventHandler(ignoreCancelled=true)
    public void chat(io.papermc.paper.event.player.AsyncChatEvent e) {
        Component badge=titles.get(e.getPlayer().getUniqueId());
        if (badge==null) return;
        var original=e.renderer();
        e.renderer((source,display,message,viewer)->original.render(source,badge.append(display),message,viewer));
    }

    @org.bukkit.event.EventHandler(ignoreCancelled=true)
    public void apple(org.bukkit.event.player.PlayerItemConsumeEvent e) {
        Player p=e.getPlayer();
        if (e.getItem().getType()!=org.bukkit.Material.GOLDEN_APPLE || !p.getScoreboardTags().contains("kitpvp.skin.warrior.gold_sentry")) return;
        var obj=Bukkit.getScoreboardManager().getMainScoreboard().getObjective("kitpvp.kit");
        if (obj!=null && obj.getScore(p.getName()).getScore()==1)
            p.getWorld().spawnParticle(org.bukkit.Particle.WAX_ON,p.getLocation().add(0,1,0),16,0.35,0.55,0.35,0.05);
    }
    private void awarded(UUID u,Profiles.Goal g) {
        Bukkit.getScheduler().runTask(this,()->{
            Player p=Bukkit.getPlayer(u);
            for (String cmd:g.commands()) {
                String user=p==null?u.toString():p.getName();
                Bukkit.dispatchCommand(Bukkit.getConsoleSender(),cmd.replace("%player%",user).replace("%uuid%",u.toString()));
            }
            if (p==null) return;
            Component msg=Component.text("★ "+p.getName()+" 达成成就 · "+goalName(g),GOLD);
            if (group(g).equals("b")) Bukkit.getOnlinePlayers().forEach(v->v.sendMessage(msg));
            else p.sendMessage(msg);
            p.playSound(p.getLocation(),"minecraft:ui.toast.challenge_complete",0.45f,1.2f);
            for (String id:g.rewards()) p.sendMessage(Component.text("解锁 "+name(id)+"  ",GREEN)
                .append(link("立即装备","/personal "+id.split("[.]")[0]+" 0 "+id+" equip")));
            if (!g.commands().isEmpty()) p.sendMessage(Component.text("解锁 "+commandReward(g)+"  ",GREEN)
                .append(link("音乐盒","/musicbox")));
            p.sendMessage(link("查看个性化","/personal"));
        });
    }
    private String commandReward(Profiles.Goal g) {
        return getConfig().getString("achievements."+g.id()+".reward_name",
            g.id().equals("p08_solo")?"音乐盒 · Inhuman":"特别奖励");
    }
    private String group(Profiles.Goal g) {
        return g.id().startsWith("p")?"p":g.id().startsWith("b")?"b":"a";
    }

    void applySkin(Player p) {
        UUID u=p.getUniqueId();
        if (!queued.add(u)) return;
        Bukkit.getScheduler().runTask(this,()->{
            queued.remove(u);
            if (p.isOnline()) paint(p);
        });
    }
    @org.bukkit.event.EventHandler
    public void armor(com.destroystokyo.paper.event.player.PlayerArmorChangeEvent e) {
        applySkin(e.getPlayer());
    }
    @org.bukkit.event.EventHandler
    public void track(io.papermc.paper.event.player.PlayerTrackEntityEvent e) {
        if (e.getEntity() instanceof Player p && hats.contains(p.getUniqueId()))
            Bukkit.getScheduler().runTask(this,()->{ if (p.isOnline()) paint(p); });
    }
    private void paint(Player p) {
        var obj=Bukkit.getScoreboardManager().getMainScoreboard().getObjective("kitpvp.kit");
        int kit=obj==null?-1:obj.getScore(p.getName()).getScore();
        UUID u=p.getUniqueId();
        Skin skin=null;
        for (var entry:cache.getOrDefault(u,Map.of()).entrySet()) {
            if (entry.getKey().startsWith("skin.") && kitIds.getOrDefault(entry.getKey().substring(5),-2)==kit)
                skin=skins.get(entry.getValue());
        }
        var inv=p.getInventory();
        var parts=inv.getArmorContents();
        boolean changed=false;
        for (var item:parts) {
            changed |= trim(item,skin);
            changed |= dye(item,skin);
        }
        if (changed) inv.setArmorContents(parts);
        var helmet=inv.getHelmet();
        boolean hat=skin!=null && !skin.head().isEmpty() && (helmet==null || helmet.getType().isAir())
            && !p.getScoreboardTags().contains("kitpvp.in_lobby") && p.getGameMode()!=org.bukkit.GameMode.SPECTATOR;
        if (hat) {
            hats.add(u);
            helmet=new org.bukkit.inventory.ItemStack(org.bukkit.Material.PLAYER_HEAD);
            var meta=(org.bukkit.inventory.meta.SkullMeta)helmet.getItemMeta();
            meta.displayName(Component.text(skin.head(),RED));
            // Minecraft Heads #6762. A fixed textures property also works in offline mode.
            String value=getConfig().getString("textures."+skin.head(),skin.head().equals("麦当劳")
                ? "eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWFmOTk2M2MzZTJkNWRhZTY2MGNjY2U4MzllY2FjOWRiOWIxYTJjNzU3NTViN2ZlMmNjMWNkYjhjMTIyNTIifX19" : "");
            if (!value.isEmpty()) {
                var profile=Bukkit.createProfile(UUID.nameUUIDFromBytes(value.getBytes(java.nio.charset.StandardCharsets.UTF_8)));
                profile.setProperty(new com.destroystokyo.paper.profile.ProfileProperty("textures",value));
                meta.setPlayerProfile(profile);
            }
            helmet.setItemMeta(meta);
        } else if (!hats.remove(u)) return;
        if (helmet==null) helmet=new org.bukkit.inventory.ItemStack(org.bukkit.Material.AIR);
        for (Player viewer:Bukkit.getOnlinePlayers()) if (viewer.canSee(p) && viewer.getWorld()==p.getWorld())
            viewer.sendEquipmentChange(p,org.bukkit.inventory.EquipmentSlot.HEAD,helmet);
    }

    private boolean dye(org.bukkit.inventory.ItemStack item,Skin skin) {
        if (item==null || !(item.getItemMeta() instanceof org.bukkit.inventory.meta.LeatherArmorMeta leather)) return false;
        var key=new NamespacedKey(this,"original_color");
        var data=leather.getPersistentDataContainer();
        var type=org.bukkit.persistence.PersistentDataType.INTEGER;
        Integer saved=data.get(key,type);
        int rgb=skin==null?-1:switch (skin.pattern()) {
            case "silence" -> skin.material().equals("amethyst")?0x48234E:0x521821;
            case "ward" -> 0x201D36;
            case "coast" -> 0xAA171E;
            case "sentry" -> 0x233954;
            default -> -1;
        };
        if (rgb<0) {
            if (saved==null) return false;
            leather.setColor(saved==-1?null:org.bukkit.Color.fromRGB(saved));
            data.remove(key);
        } else {
            if (leather.getColor().asRGB()==rgb) return false;
            if (saved==null) data.set(key,type,leather.getColor().equals(Bukkit.getItemFactory().getDefaultLeatherColor())?-1:leather.getColor().asRGB());
            leather.setColor(org.bukkit.Color.fromRGB(rgb));
        }
        item.setItemMeta(leather);
        return true;
    }

    private boolean trim(org.bukkit.inventory.ItemStack item,Skin skin) {
        if (item==null || !(item.getItemMeta() instanceof org.bukkit.inventory.meta.ArmorMeta armor)) return false;
        var key=new NamespacedKey(this,"original_trim");
        var data=armor.getPersistentDataContainer();
        var type=org.bukkit.persistence.PersistentDataType.STRING;
        String saved=data.get(key,type);
        var old=armor.getTrim();
        if (skin==null && saved==null) return false;
        String material=skin==null?"":skin.material(),pattern=skin==null?"":skin.pattern();
        if (skin==null && !saved.isEmpty()) {
            String[] fields=saved.split("/");
            material=fields[0]; pattern=fields[1];
        }
        org.bukkit.inventory.meta.trim.ArmorTrim next=null;
        if (skin!=null && material.equals("gold") && item.getType().name().startsWith("GOLDEN_"))
            material="redstone";
        if (!material.isEmpty()) {
            var tm=org.bukkit.Registry.TRIM_MATERIAL.get(NamespacedKey.minecraft(material));
            var tp=org.bukkit.Registry.TRIM_PATTERN.get(NamespacedKey.minecraft(pattern));
            if (tm==null || tp==null) return false;
            next=new org.bukkit.inventory.meta.trim.ArmorTrim(tm,tp);
        }
        if (skin==null) data.remove(key);
        else {
            if (Objects.equals(old,next)) return false;
            if (saved==null) data.set(key,type,old==null?"":old.getMaterial().getKey().getKey()+"/"+old.getPattern().getKey().getKey());
        }
        armor.setTrim(next);
        item.setItemMeta(armor);
        return true;
    }

    private Component link(String text,String cmd) {
        return Component.text("[ " + text + " ]",AQUA).clickEvent(ClickEvent.runCommand(cmd));
    }
    private String name(String id) { return getConfig().getString("names."+id,id); }
    private String goalName(Profiles.Goal g) {
        return getConfig().getString("achievements."+g.id()+".name",g.id());
    }
    private String goalLink(Profiles.Goal g) {
        var section=goals.stream().filter(x->group(x).equals(group(g))).toList();
        return "/personal "+group(g)+" "+(section.indexOf(g)/6);
    }
    private void menu(Player p,String[] args) throws SQLException {
        UUID u=p.getUniqueId();
        String tab=args.length==0 ? "" : args[0];
        String title=switch(tab) {
            case "skin" -> "职业皮肤";
            case "title" -> "称号";
            case "effect" -> "大厅特效";
            case "goals" -> "成就";
            case "a" -> "综合成就";
            case "b" -> "职业成就";
            case "p" -> "竞技场成就";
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
        var owned=new HashSet<String>();
        List<String> list=new ArrayList<>();
        for (String item:items) if (item.startsWith(tab+".")) {
            list.add(item);
            if (profiles.owns(u,item)) owned.add(item);
        }
        list.sort(Comparator.comparing(item->!owned.contains(item)));
        if (tab.equals("goals")) {
            var counts=new HashMap<String,Integer>();
            int total=0;
            for (var g:goals) if (profiles.progress(u,g.id())>=g.target()) {
                counts.merge(group(g),1,Integer::sum); total++;
            }
            p.sendMessage(Component.text("◇ 成就   "+total+" / "+goals.size(),GOLD));
            for (String k:List.of("a","b","p")) {
                long n=goals.stream().filter(g->group(g).equals(k)).count();
                if (n==0) continue;
                String label=k.equals("a")?"综合成就":k.equals("b")?"职业成就":"竞技场成就";
                p.sendMessage(link(label,"/personal "+k).append(Component.text("  "+counts.getOrDefault(k,0)+" / "+n,GRAY)));
            }
            p.sendMessage(link("返回个性化","/personal"));
            return;
        }
        boolean achievements=Set.of("a","b","p").contains(tab);
        var section=goals.stream().filter(g->group(g).equals(tab)).toList();
        int size=achievements ? section.size() : list.size();
        int last=Math.max(0,(size-1)/6);
        page=Math.min(page,last);
        if (!achievements && args.length==4 && list.contains(args[2])) {
            String item=args[2], slot=Profiles.slot(item);
            if (!profiles.owns(u,item)) { p.sendMessage("尚未解锁。"); return; }
            if ("clear".equals(args[3]) && item.equals(profiles.selected(u).get(slot))) profiles.run(u,"clear",slot);
            if ("equip".equals(args[3])) profiles.run(u,"equip",item);
            refresh(p);
        }
        p.sendMessage(Component.text("◇ "+title+"   "+(page+1)+" / "+(last+1),GOLD));
        if (size==0) p.sendMessage(Component.text("暂无"+title+"，敬请期待。",GRAY));
        var selected=profiles.selected(u);
        for(int i=page*6;i<Math.min(size,page*6+6);i++) {
            if (achievements) {
                var g=section.get(i);
                int n=profiles.progress(u,g.id());
                String desc=getConfig().getString("achievements."+g.id()+".description",g.event());
                p.sendMessage(Component.text(goalName(g)+"  "+n+"/"+g.target(),n>=g.target()?GREEN:GOLD)
                    .append(Component.text("  "+desc,GRAY)));
                var rewards=new ArrayList<>(g.rewards().stream().map(this::name).toList());
                if (!g.commands().isEmpty()) rewards.add(commandReward(g));
                p.sendMessage(Component.text("  奖励 · "+String.join("、",rewards),AQUA));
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
                            goalLink(sources.get(0)))));
                }
            }
        }
        Component nav=achievements?link("成就分类","/personal goals"):link("返回个性化","/personal");
        if(page>0) nav=nav.append(Component.text("  ")).append(link("上一页",base+" "+(page-1)));
        if(page<last) nav=nav.append(Component.text("  ")).append(link("下一页",base+" "+(page+1)));
        p.sendMessage(nav);
    }
}
