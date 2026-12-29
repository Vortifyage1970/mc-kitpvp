package kitpvp;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import net.kyori.adventure.audience.Audience;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.event.ClickEvent;
import net.kyori.adventure.text.format.NamedTextColor;
import org.bukkit.*;
import org.bukkit.command.*;
import org.bukkit.entity.Player;
import org.bukkit.event.*;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.util.Vector;
import org.bukkit.util.BoundingBox;

/** Private, non-destructive cover practice inside the existing hall. */
public final class CoverDrill extends JavaPlugin implements Listener {
    private static final int FUSE = 100;
    private static final int PREP = 50;
    private static final double[] SAMPLE = {0.06, 0.5, 0.94};
    private static final int SAMPLES = 27;
    private static final NamedTextColor RED = NamedTextColor.RED;
    private static final NamedTextColor GOLD = NamedTextColor.GOLD;
    private static final NamedTextColor GREEN = NamedTextColor.GREEN;
    private static final NamedTextColor GRAY = NamedTextColor.GRAY;
    private static final String[] BRIEF = {
        "第一课   躲到石柱背后。绿点是建议站位。",
        "第二课   换个方向来。别让肩膀露在外面。",
        "第三课   斜着来。记住红光的位置和石柱连成的线。"
    };
    private record Stage(double x, double z, double dx, double dz) {
        Location point(World w, double along, double height) {
            return new Location(w, x + dx * along, 67 + height, z + dz * along);
        }
    }
    private static final Stage[] STAGES = {
        new Stage(619.5,246.5,0,1),
        new Stage(606.5,259.5,1,0),
        new Stage(633.5,273.5,-0.70710678,-0.70710678)
    };
    private static final class Run {
        int stage, age, passed;
        final Location home;
        Run(Player p) { home = p.getLocation(); }
    }
    private final Map<UUID,Run> runs = new HashMap<>();

    @Override public void onEnable() {
        Bukkit.getPluginManager().registerEvents(this, this);
        Bukkit.getScheduler().runTaskTimer(this, () -> {
            if (runs.isEmpty()) return;
            for (UUID id : java.util.List.copyOf(runs.keySet())) {
                Player p = Bukkit.getPlayer(id);
                Run r = runs.get(id);
                if (r == null) continue;
                if (p == null || !inHall(p) || p.isDead() || p.getWorld() != r.home.getWorld()) {
                    runs.remove(id);
                    continue;
                }
                tick(p,r);
            }
        },1,1);
    }

    @EventHandler public void quit(PlayerQuitEvent e) { runs.remove(e.getPlayer().getUniqueId()); }

    private boolean inHall(Player p) {
        var trial = Bukkit.getScoreboardManager().getMainScoreboard().getObjective("kitpvp.trial");
        Location q = p.getLocation();
        return p.getWorld() == Bukkit.getWorlds().get(0)
            && p.getScoreboardTags().contains("kitpvp.in_trial")
            && !p.getScoreboardTags().contains("kitpvp.selected")
            && !p.getScoreboardTags().contains("kitpvp.in_pve")
            && trial != null && trial.getScore(p.getName()).getScore() == 7
            && q.getX() >= 600 && q.getX() < 640 && q.getZ() >= 240 && q.getZ() < 280
            && q.getY() >= 66 && q.getY() <= 81;
    }
    private static void say(Player p, String text, NamedTextColor color) {
        ((Audience)p).sendMessage(Component.text(text,color));
    }
    private static void bar(Player p, String text, NamedTextColor color) {
        ((Audience)p).sendActionBar(Component.text(text,color));
    }
    @Override public boolean onCommand(CommandSender sender, Command cmd, String label, String[] args) {
        if (!(sender instanceof Player p)) return true;
        if (args.length == 1 && args[0].equalsIgnoreCase("stop")) {
            Run r = runs.remove(p.getUniqueId());
            if (r != null && inHall(p)) finish(p,r,false);
            return true;
        }
        if (args.length != 0) return false;
        var game = Bukkit.getScoreboardManager().getMainScoreboard().getObjective("kitpvp.game");
        if (game == null || game.getScore("#debug").getScore() != 1 || game.getScore("#state").getScore() != 0) {
            say(p,"防爆课仅在未开局的 debug 模式开放。",GRAY);
            return true;
        }
        if (!inHall(p)) {
            say(p,"请先进入七号试炼大厅。",GRAY);
            return true;
        }
        if (runs.containsKey(p.getUniqueId())) {
            say(p,"练习进行中，输入 /cover stop 可退出。",GRAY);
            return true;
        }
        say(p,"防爆课  ·  三次练习，红光代表核弹。没有真实伤害。",GOLD);
        runs.put(p.getUniqueId(),new Run(p));
        return true;
    }

    private static boolean clear(Location q) {
        return q.getBlock().isPassable() && q.clone().add(0,1,0).getBlock().isPassable()
            && q.clone().subtract(0,1,0).getBlock().getType().isSolid();
    }

    private void tick(Player p, Run r) {
        World w = p.getWorld();
        Stage stage = STAGES[r.stage];
        Location blast = stage.point(w,8,0.15);
        if (r.age == 0) {
            Location start = stage.point(w,3,0);
            start.setDirection(blast.toVector().subtract(start.toVector()).setY(0));
            if (!clear(start) || !stage.point(w,0,1).getBlock().getType().isSolid() || !p.teleport(start)) {
                runs.remove(p.getUniqueId());
                say(p,"场地已改变或无法传送，请先重置试炼大厅。",RED);
                return;
            }
            say(p, BRIEF[r.stage], GOLD);
        }
        int left = PREP + FUSE - r.age;
        if (left == FUSE) {
            say(p,"核弹将在5秒后爆炸",NamedTextColor.YELLOW);
            p.playSound(p.getLocation(), Sound.ENTITY_WITHER_SPAWN,0.15f,1.4f);
        }
        if (left > 0 && left % 5 == 0) {
            p.spawnParticle(Particle.FLAME,blast.clone().add(0,0.65,0),10,0.18,0.55,0.18,0.005);
            if (r.stage == 0) p.spawnParticle(Particle.VILLAGER_HAPPY,stage.point(w,-1.4,0.3),6,0.12,0.3,0.12,0);
            if (left > FUSE) bar(p,"记住火焰的位置，再转身找石柱",GOLD);
            else {
                boolean safe = r.stage == 0 && blocked(p,blast) == SAMPLES;
                String status = r.stage == 0 ? (safe ? "   已遮住" : "   仍暴露") : "";
                bar(p, String.format(java.util.Locale.ROOT,"%.1f 秒%s",left/20.0,status),safe?GREEN:RED);
                if (left % 20 == 0) p.playSound(p.getLocation(),Sound.BLOCK_NOTE_BLOCK_HAT,0.6f,1.2f);
            }
        }
        if (left == 0) {
            int count = blocked(p,blast);
            boolean pass = count == SAMPLES;
            if (pass) r.passed++;
            p.spawnParticle(Particle.EXPLOSION_LARGE, blast,1);
            p.playSound(blast,Sound.ENTITY_GENERIC_EXPLODE,0.5f,1);
            bar(p,pass?"躲过了！":"还有身体露在外面",pass?GREEN:RED);
            say(p,pass?"完全遮挡。":count==0?"没挡住。让石柱处在你和火焰中间。":
                "挡住了 "+count+"/27 个采样点。往柱子中心线靠一点。",pass?GREEN:GRAY);
        }
        if (++r.age >= PREP + FUSE + 40) {
            r.age = 0;
            if (++r.stage == STAGES.length) {
                runs.remove(p.getUniqueId());
                finish(p,r,true);
            }
        }
    }

    // Approximate exposure, never apply damage or infer a survival guarantee.
    private static int blocked(Player p, Location blast) {
        BoundingBox b = p.getBoundingBox();
        int hits=0;
        for (double x:SAMPLE) for (double y:SAMPLE) for (double z:SAMPLE) {
            Vector v = new Vector(b.getMinX()+b.getWidthX()*x,b.getMinY()+b.getHeight()*y,
                b.getMinZ()+b.getWidthZ()*z).subtract(blast.toVector());
            double d=v.length();
            if (d > 0.001 && p.getWorld().rayTraceBlocks(blast,v,d,FluidCollisionMode.NEVER,true)!=null) hits++;
        }
        return hits;
    }

    private static void finish(Player p, Run r, boolean completed) {
        if (clear(r.home)) p.teleport(r.home);
        if (!completed) {bar(p,"已退出防爆课",GRAY);return;}
        say(p,"防爆课   "+r.passed+"/3   真核弹和假核弹的警报相同。",GOLD);
        ((Audience)p).sendMessage(Component.text("[再练一次]",GREEN).clickEvent(ClickEvent.runCommand("/cover")));
    }
}
