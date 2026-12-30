package kitpvp;

import java.util.*;
import org.bukkit.*;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.entity.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.*;

public final class SummonAI extends JavaPlugin implements Listener {
    private static final Set<String> UNITS = Set.of("kitpvp.tt_minion", "kitpvp.turret",
        "kitpvp.earth_minion", "kitpvp.ghost_minion", "kitpvp.tf_leader",
        "kitpvp.tf_stone", "kitpvp.tf_wood", "kitpvp.venus_dog", "kitpvp.otto_wolf",
        "kitpvp.puppet", "kitpvp.carson_thug", "kitpvp.bomb_track",
        "kitpvp.bomb_rider", "kitpvp.tamer_wolf", "kitpvp.soul_venus_dog");
    private boolean pvp;
    private Scoreboard board;
    private final Map<Mob, UUID> bindings = new WeakHashMap<>();

    private UUID binding(Mob m) {
        UUID cached = bindings.get(m);
        if (cached != null) return cached;
        long[] bits = new long[2];
        for (int i=0; i<4; i++) {
            Objective obj = board.getObjective("kitpvp.uid"+i);
            if (obj == null) return null;
            Score part = obj.getScore(m.getUniqueId().toString());
            if (!part.isScoreSet()) return null;
            bits[i/2] = (bits[i/2] << 32) | Integer.toUnsignedLong(part.getScore());
        }
        UUID id = new UUID(bits[0],bits[1]);
        bindings.put(m,id);
        return id;
    }
    private record Threat(UUID attacker, int tick) {}
    private final Map<UUID, Threat> threats = new HashMap<>();

    private boolean mobile(Mob m) {
        return !tag(m,"turret") && !m.isInsideVehicle() && !m.isLeashed()
                && !(m instanceof Wolf w && w.isSitting());
    }

    private boolean returning(Mob m, Player p) {
        return !tag(p,"in_pve") && mobile(m)
                && m.getLocation().distanceSquared(p.getLocation()) > 24*24;
    }

    public void onEnable() {
        saveDefaultConfig();
        pvp = getConfig().getBoolean("pvp", false);
        board = Bukkit.getScoreboardManager().getMainScoreboard();
        Bukkit.getPluginManager().registerEvents(this, this);
        Bukkit.getScheduler().runTaskTimer(this, this::update, 10L, 10L);
    }

    private int score(String objective, String entry) {
        Objective obj = board.getObjective("kitpvp." + objective);
        return obj == null ? 0 : obj.getScore(entry).getScore();
    }

    private static boolean tag(Entity e, String key) {
        return e.getScoreboardTags().contains("kitpvp." + key);
    }

    private static boolean enemy(Entity e) {
        return tag(e, "pve_mob") || tag(e, "wave_unit");
    }

    private static boolean pig(Entity e) {
        return tag(e,"li_pig") || tag(e,"earth_ilsacul");
    }

    private static boolean beast(Entity e) { return tag(e,"burger_beast"); }

    private static boolean ally(Entity e) {
        return tag(e,"pve_ally") && !enemy(e) && !pig(e) && !beast(e);
    }

    private boolean active(Player p) {
        if (tag(p,"downed") && !p.isDead())
            return tag(p,"pve_fighting") || (pvp && tag(p,"selected") && score("game","#state")==1);
        if (p.isDead() || p.getGameMode() != GameMode.SURVIVAL || tag(p,"spectator")
                || tag(p,"in_lobby") || tag(p,"respawn_pending")) return false;
        if (tag(p,"in_pve")) return tag(p,"pve_fighting");
        return pvp && tag(p,"selected") && score("game","#state") == 1;
    }

    private Player owner(Mob m) {
        if (enemy(m) || pig(m) || beast(m)) return null;
        boolean known = !Collections.disjoint(m.getScoreboardTags(), UNITS);
        if (m instanceof Wolf wolf && wolf.getOwner() instanceof Player p) {
            return active(p) && (known || score("kit",p.getName()) == 11) ? p : null;
        }
        if (!known) return null;
        // Never hand an orphaned summon to the next user of a recycled team slot.
        if (tag(m,"owned")) {
            UUID id = binding(m);
            Player p = id == null ? null : Bukkit.getPlayer(id);
            return p != null && active(p) ? p : null;
        }
        Team team = board.getEntryTeam(m.getUniqueId().toString());
        if (team == null) return null;
        Player found = null;
        for (Player p : Bukkit.getOnlinePlayers()) {
            if (!team.hasEntry(p.getName()) || !active(p)) continue;
            if (found != null) return null;
            found = p;
        }
        return found;
    }

    private boolean allowed(Player p, LivingEntity target) {
        if (pig(target) || !target.isValid() || target.isDead() || target.isInvulnerable()) return false;
        if (tag(p,"pve_fighting")) return target instanceof Mob && tag(target,"pve_mob");
        if (target instanceof Mob mob) {
            Player other = owner(mob);
            if (other == null || other.equals(p) || tag(other,"in_pve")) return false;
            Team team = board.getEntryTeam(p.getName());
            return team == null || !team.hasEntry(other.getName());
        }
        if (!(target instanceof Player other) || other.getGameMode()!=GameMode.SURVIVAL || !active(other) || other.equals(p)
                || tag(other,"in_pve") || tag(other,"invincible") || other.isInvisible()) return false;
        Team team = board.getEntryTeam(p.getName());
        return team == null || !team.hasEntry(other.getName());
    }

    @EventHandler(ignoreCancelled=true, priority=EventPriority.HIGH)
    public void targeting(EntityTargetLivingEntityEvent event) {
        if (event.getTarget() == null || !(event.getEntity() instanceof Mob m)) return;
        if (pig(m)) return;
        if (beast(m)) {
            if ((enemy(m) || tag(m,"pve_wild") || pvp) && !prey(m,event.getTarget()))
                event.setCancelled(true);
            return;
        }
        if (ally(m)) {
            if (!arenaTarget(event.getTarget())) event.setCancelled(true);
            return;
        }
        Player p = owner(m);
        if (p != null && (p.getWorld() != m.getWorld() || returning(m,p)
                || !allowed(p, event.getTarget()))) event.setCancelled(true);
    }

    private static boolean arenaTarget(LivingEntity e) {
        return e instanceof Mob && tag(e,"pve_mob") && !pig(e)
            && !e.isInvulnerable() && e.isValid() && !e.isDead();
    }

    @EventHandler(ignoreCancelled=true, priority=EventPriority.MONITOR)
    public void launch(ProjectileLaunchEvent event) {
        Projectile shot = event.getEntity();
        if (shot.getShooter() instanceof Mob m && ally(m))
            shot.addScoreboardTag("kitpvp.pve_ally");
    }

    @EventHandler(ignoreCancelled=true, priority=EventPriority.HIGH)
    public void friendlyFire(EntityDamageByEntityEvent event) {
        Entity src = event.getDamager();
        if (src instanceof Projectile shot && shot.getShooter() instanceof Entity shooter) src = shooter;
        if (!(event.getEntity() instanceof LivingEntity victim)) return;
        // The source can be dead or disconnected by the time the arrow or blast lands.
        if (ally(event.getDamager()) || ally(src)) {
            if (!enemy(victim) && !beast(victim)
                    && !(tag(src,"carson_boom") && tag(victim,"carson_thug")))
                event.setCancelled(true);
            return;
        }
        if (!(src instanceof Mob m)) return;
        if (tag(m,"bomb_track") && event.getCause()==EntityDamageEvent.DamageCause.ENTITY_EXPLOSION) return;
        Player p = owner(m);
        if (p == null) return;
        if (tag(p,"pve_fighting") && (victim instanceof Player || !enemy(victim))) event.setCancelled(true);
        if (victim.equals(p) || (victim instanceof Mob ally && p.equals(owner(ally))))
            event.setCancelled(true);
    }

    @EventHandler(ignoreCancelled=true, priority=EventPriority.MONITOR)
    public void remember(EntityDamageByEntityEvent event) {
        if (!pvp || event.getFinalDamage() <= 0) return;
        Entity hit = event.getEntity();
        Player p = hit instanceof Player player ? player : hit instanceof Mob m ? owner(m) : null;
        if (p == null || !active(p) || tag(p,"in_pve")) return;
        Entity src = event.getDamager();
        if (src instanceof Projectile shot && shot.getShooter() instanceof Entity shooter) src = shooter;
        if (src instanceof LivingEntity attacker && allowed(p,attacker))
            threats.put(hit.getUniqueId(), new Threat(src.getUniqueId(),Bukkit.getCurrentTick()));
    }

    private LivingEntity retaliation(Mob m, Player p, Entity victim) {
        Threat t = threats.get(victim.getUniqueId());
        if (t == null) return null;
        Entity src = Bukkit.getEntity(t.attacker());
        if (!(src instanceof LivingEntity a) || a.getWorld() != m.getWorld()
                || !allowed(p,a) || m.getLocation().distanceSquared(a.getLocation()) > 400
                || !m.hasLineOfSight(a)) return null;
        return a;
    }

    private void guard(Mob m, Player p) {
        LivingEntity old = m.getTarget();
        Location pos = m.getLocation();
        if (returning(m,p)) {
            if (old != null) m.setTarget(null);
            m.getPathfinder().moveTo(p,1.15);
            return;
        }
        LivingEntity best = retaliation(m,p,p);
        if (best == null) best = retaliation(m,p,m);
        if (best == null) {
            if (old != null && old.getWorld() == m.getWorld() && allowed(p,old)
                    && pos.distanceSquared(old.getLocation()) <= 400 && m.hasLineOfSight(old)) best = old;
            if (!(best instanceof Player)) {
                double min = best == null ? 256 : pos.distanceSquared(best.getLocation()) * 0.64;
                for (Entity e : m.getNearbyEntities(16,12,16)) {
                    if (!(e instanceof LivingEntity a) || a.equals(m)) continue;
                    if (best instanceof Player && !(a instanceof Player)) continue;
                    double d = pos.distanceSquared(a.getLocation());
                    if (d > 256 || ((a instanceof Player)==(best instanceof Player) && d >= min)
                            || !allowed(p,a) || !m.hasLineOfSight(a)) continue;
                    best = a;
                    min = d;
                }
            }
        }
        if (old != best) m.setTarget(best);
        if (best == null && mobile(m) && pos.distanceSquared(p.getLocation()) > 64)
            m.getPathfinder().moveTo(p,1.0);
    }

    private void update() {
        threats.values().removeIf(t -> Bukkit.getCurrentTick()-t.tick() >= 60);
        Set<UUID> seen = new HashSet<>();
        for (Player p : Bukkit.getOnlinePlayers()) {
            if (!active(p)) continue;
            for (Entity e : p.getNearbyEntities(36,20,36)) {
                if (!(e instanceof Mob m) || !seen.add(e.getUniqueId()) || !m.hasAI()) continue;
                if (pig(m)) continue;
                if (beast(m)) {
                    if (enemy(m) || tag(m,"pve_wild") || pvp) hunt(m,true);
                    continue;
                }
                if (ally(m)) { hunt(m,false); continue; }
                Player master = owner(m);
                if (master == null || master.getWorld() != m.getWorld()) continue;
                if (tag(master,"pve_fighting")) {
                    m.addScoreboardTag("kitpvp.pve_ally");
                    hunt(m,false);
                } else guard(m,master);
            }
        }
    }

    // Deliberately no owner or team preference. Limit the beast to its own game.
    private boolean prey(Mob m, LivingEntity e) {
        if (e.equals(m) || pig(e) || !e.isValid() || e.isDead() || e.isInvulnerable()) return false;
        boolean arena = enemy(m) || tag(m,"pve_wild");
        if (e instanceof Player p)
            return active(p) && p.getGameMode()==GameMode.SURVIVAL && !tag(p,"invincible")
                    && arena == tag(p,"pve_fighting");
        if (!(e instanceof Mob mob)) return false;
        if (arena) return ally(mob) || enemy(mob) || tag(mob,"pve_wild");
        return !enemy(mob) && !ally(mob) && !tag(mob,"pve_wild")
                && (beast(mob) || tag(mob,"owned") || owner(mob)!=null);
    }

    private void hunt(Mob m, boolean wild) {
        LivingEntity old = m.getTarget();
        Location pos = m.getLocation();
        if (!wild && old!=null && arenaTarget(old) && old.getWorld()==m.getWorld()
                && pos.distanceSquared(old.getLocation())<=400 && m.hasLineOfSight(old)) return;
        LivingEntity best = null;
        double min = 256;
        for (Entity candidate : m.getNearbyEntities(16,12,16)) {
            if (!(candidate instanceof LivingEntity e) || e.equals(m)) continue;
            double d = pos.distanceSquared(e.getLocation());
            if (d>min || !(wild ? prey(m,e) : arenaTarget(e)) || !m.hasLineOfSight(e)) continue;
            best=e;
            min=d;
        }
        if (best!=old) m.setTarget(best);
    }
}
