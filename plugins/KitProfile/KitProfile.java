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
                g.getInt("target"),g.getStringList("rewards")));
        }
        try {
            Class.forName("org.sqlite.JDBC");
            profiles = new Profiles("jdbc:sqlite:" + getDataFolder().toPath().resolve("profiles.db"),
                new HashSet<>(items),goals);
        } catch (Exception e) { throw new IllegalStateException("Cannot open profiles",e); }
        hookKeys.add(NamespacedKey.fromString("kitpvp:profile/begin"));
        hookKeys.add(NamespacedKey.fromString("kitpvp:profile/life"));
        hookKeys.add(NamespacedKey.fromString("kitpvp:profile/end"));
        for (Profiles.Goal g : goals) {
            NamespacedKey k = NamespacedKey.fromString("kitpvp:profile/ev/" + g.event());
            if (k != null && !hookKeys.contains(k)) hookKeys.add(k);
        }
        hookKeys.removeIf(k -> Bukkit.getAdvancement(k) == null);
        budget = 0;
        getServer().getScheduler().runTaskTimer(this, this::poll, 20L, 10L);
    }


    // 数据包用 advancement grant 触发：kitpvp:profile/begin|life|end、kitpvp:profile/ev/<事件>。
    // 这里轮询检测而不是监听 PlayerAdvancementDoneEvent——没有 display 的成就不会派发那个事件。
    // 每次处理完都撤销判据，所以同一个成就可以反复触发。
    private final List<NamespacedKey> hookKeys = new ArrayList<>();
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
                case "begin" -> profiles.run(u, "begin", "");
                case "life" -> profiles.run(u, "life", "");
                case "end" -> { if (profiles.active(u)) profiles.run(u, "end", ""); }
                default -> {
                    if (rest.startsWith("ev/") && profiles.active(u)) profiles.run(u, "event", rest.substring(3));
                }
            }
        } catch (SQLException e) {
            if (budget++ % 20 == 0) getLogger().log(Level.WARNING, "Profile hook " + rest + " " + u, e);
        } catch (IllegalArgumentException e) { /* 不在对局中或未知事件，忽略 */ }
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
