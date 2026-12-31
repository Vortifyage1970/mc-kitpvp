package kitpvp;

import java.sql.*;
import java.util.*;

final class Profiles implements AutoCloseable {
    record Goal(String id, String event, String scope, int target, List<String> rewards, List<String> commands, List<String> only, boolean hidden) {
        Goal(String id, String event, String scope, int target, List<String> rewards, List<String> commands) {
            this(id, event, scope, target, rewards, commands, List.of(), false);
        }
    }
    private final Connection db;
    private final Set<String> items;
    private final List<Goal> goals;
    private final Map<UUID,String> rounds = new HashMap<>();
    private final java.util.function.BiConsumer<UUID,Goal> runner;

    static String slot(String item) {
        if (!item.matches("(skin[.][a-z0-9_]+|title|effect)[.][a-z0-9_]+"))
            throw new IllegalArgumentException("Invalid cosmetic: " + item);
        return item.substring(0, item.lastIndexOf('.'));
    }

    Profiles(String url, Set<String> items, List<Goal> goals, java.util.function.BiConsumer<UUID,Goal> runner) throws SQLException {
        this.items = Set.copyOf(items);
        this.goals = List.copyOf(goals);
        this.runner = runner;
        items.forEach(Profiles::slot);
        for (Goal g : goals)
            if (!g.id.matches("[a-z0-9_]+") || !g.event.matches("[a-z0-9_]+")
                || !Set.of("round","life","lifetime").contains(g.scope) || g.target < 1
                || (g.rewards.isEmpty() && g.commands.isEmpty()) || !items.containsAll(g.rewards))
                throw new IllegalArgumentException("Invalid goal: " + g.id);
        db = DriverManager.getConnection(url);
        try (Statement s = db.createStatement()) {
            s.execute("CREATE TABLE IF NOT EXISTS grants(player TEXT,item TEXT,source TEXT,PRIMARY KEY(player,item,source))");
            s.execute("CREATE TABLE IF NOT EXISTS equipped(player TEXT,slot TEXT,item TEXT,PRIMARY KEY(player,slot))");
            s.execute("CREATE TABLE IF NOT EXISTS progress(player TEXT,goal TEXT,epoch TEXT,n INTEGER,PRIMARY KEY(player,goal))");
            s.execute("CREATE TABLE IF NOT EXISTS arena_records(player TEXT,mode TEXT,wave INTEGER,kit INTEGER,best INTEGER,bestkit INTEGER,PRIMARY KEY(player,mode))");
            s.execute("CREATE TABLE IF NOT EXISTS stars(player TEXT,kit INTEGER,PRIMARY KEY(player,kit))");
            s.execute("CREATE TABLE IF NOT EXISTS harvest(player TEXT PRIMARY KEY,n INTEGER)");
            s.execute("CREATE TABLE IF NOT EXISTS kitwins(player TEXT,kit TEXT,PRIMARY KEY(player,kit))");
        } catch (SQLException e) { db.close(); throw e; }
    }

    private PreparedStatement query(String sql, Object... args) throws SQLException {
        PreparedStatement s = db.prepareStatement(sql);
        for (int i=0; i<args.length; i++) s.setString(i+1, args[i].toString());
        return s;
    }
    private void update(String sql, Object... args) throws SQLException {
        try (var s = query(sql,args)) { s.executeUpdate(); }
    }
    private List<String> rows(String sql, Object... args) throws SQLException {
        List<String> result = new ArrayList<>();
        try (var s = query(sql,args); var r = s.executeQuery()) {
            while (r.next()) result.add(r.getString(1));
        }
        return result;
    }
    boolean owns(UUID u,String item) throws SQLException {
        return items.contains(item) && !rows("SELECT item FROM grants WHERE player=? AND item=?",u,item).isEmpty();
    }
    int progress(UUID u,String goal) throws SQLException {
        var result = rows("SELECT n FROM progress WHERE player=? AND goal=?",u,goal);
        return result.isEmpty() ? 0 : Integer.parseInt(result.get(0));
    }
    Map<String,String> selected(UUID u) throws SQLException {
        Map<String,String> result = new TreeMap<>();
        for (String item : rows("SELECT item FROM equipped WHERE player=?",u))
            if (owns(u,item)) result.put(slot(item),item);
        return Map.copyOf(result);
    }
    /* 发奖：物品进 grants 表；命令型奖励（如 LuckPerms 权限）下一刻以控制台执行 */
    private final List<Goal> pending = new ArrayList<>();
    private void commit(UUID u) throws SQLException {
        db.commit();
        for (Goal g : pending) runner.accept(u,g);
        pending.clear();
    }

    private void award(UUID u, Goal g) throws SQLException {
        for (String item : g.rewards()) update("INSERT OR IGNORE INTO grants VALUES(?,?,?)", u, item, g.id());
        pending.add(g);
    }

    private void reset(UUID u,boolean lifeOnly) throws SQLException {
        for (Goal g : goals)
            if (g.scope.equals("life") || (!lifeOnly && g.scope.equals("round")))
                update("DELETE FROM progress WHERE player=? AND goal=? AND n<?",u,g.id,g.target);
    }
    /* 仅限名单内的玩家完成（隐藏成就用）；名单为空表示不限 */
    private boolean permitted(UUID u, Goal g) {
        if (g.only().isEmpty()) return true;
        String name = org.bukkit.Bukkit.getOfflinePlayer(u).getName();
        return name != null && g.only().contains(name);
    }
    private void event(UUID u,String event) throws SQLException {
        if (!rounds.containsKey(u)) throw new IllegalArgumentException("No active match");
        for (Goal g : goals) {
            if (!event.equals(g.event) || progress(u,g.id())>=g.target() || !permitted(u,g)) continue;
            String epoch = g.scope.equals("lifetime") ? "all" : rounds.get(u);
            update("INSERT INTO progress VALUES(?,?,?,1) ON CONFLICT(player,goal) DO UPDATE SET n=CASE WHEN epoch=excluded.epoch THEN n+1 ELSE 1 END,epoch=excluded.epoch WHERE n<?",
                u,g.id,epoch,g.target);
            if (!rows("SELECT goal FROM progress WHERE player=? AND goal=? AND n=?",u,g.id,g.target).isEmpty())
                award(u,g);
        }
    }
    boolean active(UUID u) { return rounds.containsKey(u); }
    /* 管理用：把某条成就的进度直接写成 n，够了就发奖 */
    String setProgress(UUID u, String goalId, int n) throws SQLException {
        Goal g = null;
        for (Goal x : goals) if (x.id().equals(goalId)) { g = x; break; }
        if (g == null) throw new IllegalArgumentException("Unknown goal: " + goalId);
        if (!permitted(u, g)) throw new IllegalArgumentException("此成就仅限 " + String.join(" / ", g.only()) + " 完成");
        int value = Math.min(g.target(), Math.max(0, n));
        boolean wasComplete = progress(u,g.id()) >= g.target();
        db.setAutoCommit(false);
        try {
            String epoch = g.scope().equals("lifetime") ? "all" : "manual";
            update("INSERT INTO progress VALUES(?,?,?,?) ON CONFLICT(player,goal) DO UPDATE SET n=excluded.n,epoch=excluded.epoch", u, g.id(), epoch, value);
            if (!wasComplete && value >= g.target()) award(u, g);
            commit(u);
            return "OK " + g.id() + " = " + value + "/" + g.target();
        } catch (SQLException | RuntimeException e) {
            pending.clear();
            db.rollback();
            throw e;
        } finally { db.setAutoCommit(true); }
    }

    /* 「用 N 个不同职业获胜」：按去重后的职业数判定，不是按次数。 */
    void winKit(UUID u, String kit) throws SQLException {
        if (!rounds.containsKey(u)) throw new IllegalArgumentException("No active match");
        db.setAutoCommit(false);
        try {
            update("INSERT OR IGNORE INTO kitwins VALUES(?,?)", u, kit);
            int n = 0;
            try (var s = query("SELECT COUNT(*) FROM kitwins WHERE player=?", u); var r = s.executeQuery()) {
                if (r.next()) n = r.getInt(1);
            }
            for (Goal g : goals) {
                if (!"win_kit".equals(g.event()) || progress(u,g.id()) >= g.target() || !permitted(u,g)) continue;
                update("INSERT INTO progress VALUES(?,?,?,?) ON CONFLICT(player,goal) DO UPDATE SET n=excluded.n,epoch=excluded.epoch", u, g.id(), "all", Math.min(g.target(),n));
                if (n >= g.target()) award(u, g);
            }
            commit(u);
        } catch (SQLException | RuntimeException e) {
            pending.clear();
            db.rollback();
            throw e;
        } finally { db.setAutoCommit(true); }
    }

    String run(UUID u,String op,String arg) throws SQLException {
        if (op.equals("show")) return "grants=" + rows("SELECT item||'@'||source FROM grants WHERE player=?",u)
            + " equipped=" + selected(u) + " progress=" + rows("SELECT goal||'='||n FROM progress WHERE player=?",u);
        db.setAutoCommit(false);
        try {
            switch (op) {
                case "grant" -> {
                    if (!items.contains(arg)) throw new IllegalArgumentException("Unknown cosmetic");
                    update("INSERT OR IGNORE INTO grants VALUES(?,?,'@admin')",u,arg);
                }
                case "revoke" -> {
                    update("DELETE FROM grants WHERE player=? AND item=? AND source='@admin'",u,arg);
                    if (!owns(u,arg)) update("DELETE FROM equipped WHERE player=? AND item=?",u,arg);
                }
                case "equip" -> {
                    if (!owns(u,arg)) throw new IllegalArgumentException("Locked");
                    update("INSERT OR REPLACE INTO equipped VALUES(?,?,?)",u,slot(arg),arg);
                }
                case "clear" -> update("DELETE FROM equipped WHERE player=? AND slot=?",u,arg);
                case "begin","end" -> reset(u,false);
                case "life" -> reset(u,true);
                case "event" -> event(u,arg);
                default -> throw new IllegalArgumentException("Unknown action");
            }
            commit(u);
            if (op.equals("begin")) rounds.put(u,UUID.randomUUID().toString());
            if (op.equals("end")) rounds.remove(u);
            return "OK";
        } catch (SQLException | RuntimeException e) {
            pending.clear();
            db.rollback();
            throw e;
        } finally { db.setAutoCommit(true); }
    }
    record Record(int wave,int kit,int best,int bestKit) {}
    Record record(UUID u,String mode) throws SQLException {
        try (var s=query("SELECT wave,kit,best,bestkit FROM arena_records WHERE player=? AND mode=?",u,mode);
             var r=s.executeQuery()) {
            return r.next()?new Record(r.getInt(1),r.getInt(2),r.getInt(3),r.getInt(4)):new Record(0,0,0,0);
        }
    }
    Record finish(UUID u,String mode,int wave,int kit,int seconds,boolean won) throws SQLException {
        Record old=record(u,mode);
        boolean faster=won && (old.best()==0 || seconds<old.best());
        update("INSERT OR REPLACE INTO arena_records VALUES(?,?,?,?,?,?)",u,mode,Math.max(old.wave(),wave),
            wave>old.wave()?kit:old.kit(),faster?seconds:old.best(),faster?kit:old.bestKit());
        return old;
    }
    void star(UUID u,int kit) throws SQLException {
        if (kit>=65 && kit<=73) update("INSERT OR IGNORE INTO stars VALUES(?,?)",u,kit);
    }
    void harvest(UUID u,int n) throws SQLException {
        if (n>0) update("INSERT INTO harvest VALUES(?,?) ON CONFLICT(player) DO UPDATE SET n=min(100,n+excluded.n)",u,n);
    }
    List<String> effects(UUID u) throws SQLException {
        var earned=new ArrayList<String>();
        if (rows("SELECT kit FROM stars WHERE player=?",u).size()==9) earned.add("stars");
        if (progress(u,"b16_mcd")>=3) earned.add("fries");
        if (rows("SELECT kit FROM kitwins WHERE player=? AND kit IN ('ghost','tainted_ghost')",u).size()==2) earned.add("souls");
        if (!rows("SELECT n FROM harvest WHERE player=? AND n>=100",u).isEmpty()) earned.add("wheat");
        if (record(u,"solo").best()>0 || progress(u,"p08_solo")>0) earned.add("orbit");
        if (progress(u,"a04_hundred_matches")>=100) earned.add("veteran");
        var added=new ArrayList<String>();
        for (String key:earned) {
            String id="effect."+key;
            try (var s=query("INSERT OR IGNORE INTO grants VALUES(?,?,'@effect')",u,id)) {
                if (s.executeUpdate()>0) added.add(id);
            }
        }
        return added;
    }
    public void close() throws SQLException { db.close(); }
}
