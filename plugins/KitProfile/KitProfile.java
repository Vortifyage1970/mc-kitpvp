package kitpvp;

import java.sql.*;
import java.util.*;
import java.util.logging.Level;
import org.bukkit.command.*;
import org.bukkit.plugin.java.JavaPlugin;

public final class KitProfile extends JavaPlugin {
    private Profiles profiles;

    @Override public void onEnable() {
        saveDefaultConfig();
        var goals = new ArrayList<Profiles.Goal>();
        var section = Objects.requireNonNull(getConfig().getConfigurationSection("achievements"));
        for (String id : section.getKeys(false)) {
            var g = Objects.requireNonNull(section.getConfigurationSection(id));
            goals.add(new Profiles.Goal(id,g.getString("event",""),g.getString("scope",""),
                g.getInt("target"),g.getStringList("rewards")));
        }
        try {
            Class.forName("org.sqlite.JDBC");
            profiles = new Profiles("jdbc:sqlite:" + getDataFolder().toPath().resolve("profiles.db"),
                new HashSet<>(getConfig().getStringList("items")),goals);
        } catch (Exception e) { throw new IllegalStateException("Cannot open profiles",e); }
    }
    @Override public void onDisable() {
        try { if (profiles != null) profiles.close(); }
        catch (SQLException e) { getLogger().log(Level.SEVERE,"Closing profiles",e); }
    }
    @Override public boolean onCommand(CommandSender sender,Command command,String label,String[] args) {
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
}
