package kitpvp;

import java.sql.*;
import java.util.*;
import java.util.logging.Level;
import org.bukkit.command.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.entity.Player;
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
    }
    @Override public void onDisable() {
        try { if (profiles != null) profiles.close(); }
        catch (SQLException e) { getLogger().log(Level.SEVERE,"Closing profiles",e); }
    }
    @Override public boolean onCommand(CommandSender sender,Command command,String label,String[] args) {
        if (command.getName().equals("personal")) {
            if (!(sender instanceof Player player)) return true;
            try { menu(player,args); }
            catch (SQLException e) {
                getLogger().log(Level.SEVERE,"Personal menu",e);
                player.sendMessage("暂时无法读取个性化存档。");
            }
            return true;
        }
        if (!sender.hasPermission("kitprofile.admin")) return true;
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
            p.sendMessage(link("职业皮肤","/personal skin").append(Component.text("  ")).append(link("称号","/personal title"))
                .append(Component.text("  ")).append(link("大厅特效","/personal effect")));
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
