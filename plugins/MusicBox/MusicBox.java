package kitpvp;

import java.util.List;
import java.util.Locale;
import org.bukkit.*;
import org.bukkit.command.*;
import org.bukkit.entity.Player;
import org.bukkit.event.*;
import org.bukkit.event.player.PlayerJoinEvent;
import org.bukkit.persistence.PersistentDataType;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.*;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.event.ClickEvent;
import net.kyori.adventure.text.format.NamedTextColor;

public final class MusicBox extends JavaPlugin implements Listener {
    private enum Track {
        WINNING(1, "Laura Shigihara - Winning"),
        INHUMAN(2, "ISOxo - 非人类"),
        IZANAGI(3, "上海アリス幻楽団 - 伊弉諾物質"),
        STATTRAK(4, "ISOxo - 非人类（StatTrak™）");

        final int id;
        final String title;
        final String key;
        Track(int id, String title) {
            this.id = id;
            this.title = title;
            this.key = name().toLowerCase(Locale.ROOT);
        }
    }

    private NamespacedKey choice;
    private Objective box;

    @Override public void onEnable() {
        saveDefaultConfig();
        choice = new NamespacedKey(this, "choice");
        Scoreboard board = Bukkit.getScoreboardManager().getMainScoreboard();
        box = board.getObjective("kitpvp.box");
        if (box == null) box = board.registerNewObjective("kitpvp.box", Criteria.DUMMY, Component.text("MVP"));
        Bukkit.getPluginManager().registerEvents(this, this);
        Bukkit.getScheduler().runTaskTimer(this, () -> Bukkit.getOnlinePlayers().forEach(this::sync), 1L, 20L);
    }

    @Override public void onDisable() {
        if (box != null && box.getScoreboard() != null) box.unregister();
    }

    @EventHandler public void join(PlayerJoinEvent e) { sync(e.getPlayer()); }

    private String legacy(Player p) {
        return getConfig().getString("legacy." + p.getName(), "winning");
    }

    private boolean allowed(Player p, Track track) {
        return track == Track.WINNING || track.key.equals(legacy(p))
            || p.hasPermission("kitpvp.music." + track.key);
    }

    private Track sync(Player p) {
        String key = p.getPersistentDataContainer().getOrDefault(choice, PersistentDataType.STRING, legacy(p));
        Track selected = Track.WINNING;
        for (Track t : Track.values()) {
            if (t.key.equals(key) && allowed(p,t)) selected = t;
        }
        Score score = box.getScore(p.getName());
        if (score.getScore() != selected.id) score.setScore(selected.id);
        return selected;
    }

    @Override public boolean onCommand(CommandSender sender, Command cmd, String alias, String[] args) {
        if (!(sender instanceof Player p)) return true;
        if (args.length > 0) {
            for (Track t : Track.values()) {
                if (args.length == 1 && t.key.equalsIgnoreCase(args[0]) && allowed(p,t)) {
                    p.getPersistentDataContainer().set(choice, PersistentDataType.STRING, t.key);
                    sync(p);
                    ((net.kyori.adventure.audience.Audience) p).sendMessage(Component.text("获胜时将播放 " + t.title, NamedTextColor.GREEN));
                    return true;
                }
            }
            ((net.kyori.adventure.audience.Audience) p).sendMessage(Component.text("这首凯歌不存在或尚未解锁。", NamedTextColor.RED));
        }
        Track current = sync(p);
        ((net.kyori.adventure.audience.Audience) p).sendMessage(Component.text("♫ MVP 凯歌  ·  点击选择你获胜时全服听到的音乐", NamedTextColor.GOLD));
        for (Track t : Track.values()) {
            boolean open = allowed(p,t);
            Component row = Component.text((current == t ? "✓ 已选  " : open ? "  选用  " : "  未解锁  ") + t.title,
                current == t ? NamedTextColor.GREEN : open ? NamedTextColor.AQUA : NamedTextColor.GRAY);
            if (open) row = row.clickEvent(ClickEvent.runCommand("/musicbox " + t.key));
            ((net.kyori.adventure.audience.Audience) p).sendMessage(row);
        }
        return true;
    }

    @Override public List<String> onTabComplete(CommandSender s, Command c, String alias, String[] args) {
        if (!(s instanceof Player p) || args.length != 1) return List.of();
        return java.util.Arrays.stream(Track.values()).filter(t -> allowed(p,t)).map(t -> t.key)
            .filter(k -> k.startsWith(args[0].toLowerCase(Locale.ROOT))).toList();
    }
}
