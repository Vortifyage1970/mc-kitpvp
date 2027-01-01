package kitpvp;

import java.sql.*;
import java.util.*;
import java.util.logging.Level;
import org.bukkit.command.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.entity.Player;
import org.bukkit.Bukkit;
import org.bukkit.attribute.Attribute;
import org.bukkit.attribute.AttributeModifier;
import org.bukkit.potion.PotionEffect;
import org.bukkit.potion.PotionEffectType;
import org.bukkit.NamespacedKey;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.event.ClickEvent;
import static net.kyori.adventure.text.format.NamedTextColor.*;

public final class KitProfile extends JavaPlugin implements org.bukkit.event.Listener {
    private static final Map<Integer,String> KIT_NAMES=Map.ofEntries(
        Map.entry(1,"战士"),
        Map.entry(2,"弓箭手"),
        Map.entry(3,"坦克"),
        Map.entry(4,"刺客"),
        Map.entry(5,"纵火狂"),
        Map.entry(6,"幽灵"),
        Map.entry(7,"渔夫"),
        Map.entry(8,"末影人"),
        Map.entry(9,"海盗"),
        Map.entry(10,"史莱姆"),
        Map.entry(11,"驯兽师"),
        Map.entry(12,"药剂师"),
        Map.entry(35,"里·药剂师"),
        Map.entry(36,"混沌药剂师"),
        Map.entry(37,"混沌纵火狂"),
        Map.entry(98,"李将军"),
        Map.entry(13,"农夫"),
        Map.entry(18,"狼人"),
        Map.entry(19,"炸弹兵"),
        Map.entry(23,"里·战士"),
        Map.entry(24,"里·弓箭手"),
        Map.entry(25,"里·坦克"),
        Map.entry(27,"里·纵火狂"),
        Map.entry(28,"里·幽灵"),
        Map.entry(29,"里·渔夫"),
        Map.entry(30,"里·驯兽师"),
        Map.entry(31,"里·史莱姆"),
        Map.entry(32,"里·炸弹兵"),
        Map.entry(33,"里·末影人"),
        Map.entry(34,"里·农夫"),
        Map.entry(45,"混沌战士"),
        Map.entry(69,"哈雷彗星"),
        Map.entry(46,"混沌弓箭手"),
        Map.entry(70,"火星"),
        Map.entry(65,"太阳"),
        Map.entry(66,"水星"),
        Map.entry(67,"金星"),
        Map.entry(87,"文明小子"),
        Map.entry(88,"李朱俊泽"),
        Map.entry(68,"地球"),
        Map.entry(14,"僵尸"),
        Map.entry(71,"冥王星"),
        Map.entry(89,"汉堡小子"),
        Map.entry(97,"烛之武"),
        Map.entry(77,"陷阱师"),
        Map.entry(15,"附魔师"),
        Map.entry(99,"里·附魔师"),
        Map.entry(78,"斗士"),
        Map.entry(80,"傀儡师"),
        Map.entry(90,"电棍"),
        Map.entry(72,"海王星"),
        Map.entry(73,"天王星"));
    private Profiles profiles;
    private final List<Profiles.Goal> goals = new ArrayList<>();
    private final List<String> items = new ArrayList<>();

    @Override public void onEnable() {
        saveDefaultConfig();
        items.addAll(getConfig().getStringList("items"));
        for (String id:EFFECT_NAMES.keySet()) if (!items.contains(id)) items.add(id);
        Bukkit.getScheduler().runTaskTimer(this,this::lobbyParticles,10L,10L);
        var section = Objects.requireNonNull(getConfig().getConfigurationSection("achievements"));
        for (String id : section.getKeys(false)) {
            var g = Objects.requireNonNull(section.getConfigurationSection(id));
            goals.add(new Profiles.Goal(id,g.getString("event",""),g.getString("scope",""),
                g.getInt("target"),g.getStringList("rewards"),g.getStringList("commands"),
                g.getStringList("only"),g.getBoolean("hidden",false)));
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
                    if (p != null) {
                        clearOrbit(p);
                        sessions.put(u,new Run(p));
                        applySkin(p);
                    }
                }
                case "life" -> profiles.run(u, "life", "");
                case "refresh" -> {
                    Player p = getServer().getPlayer(u);
                    if (p != null) applySkin(p);
                }
                case "shade" -> shade(Bukkit.getPlayer(u));
                case "arena_failed" -> result(u,false);
                case "end" -> {
                    Run r=sessions.remove(u);
                    if (profiles.active(u)) profiles.run(u,"end","");
                    if (r!=null) {
                        profiles.harvest(u,r.tilled);
                        checkEffects(u);
                    }
                }
                default -> {
                    if (!rest.startsWith("ev/")) return;
                    String ev = rest.substring(3);
                    if (ev.equals("match_played")) result(u,false);
                    if (ev.equals("pve_clear")) result(u,true);
                    if (ev.equals("match_win")) victory(Bukkit.getPlayer(u));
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
            clearOrbit(p);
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
        syncOrbit(p);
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
        Run previous=sessions.get(p.getUniqueId());
        if (previous!=null && (score("kitpvp.game",previous.arena?"#pve":"#state")==0 ||
                previous.instance!=score("kitpvp.game",previous.arena?"#arena_id":"#profile_round")))
            discard(p.getUniqueId(),previous);
        refresh(p);
        try { checkEffects(p.getUniqueId()); }
        catch (SQLException ex) { getLogger().log(Level.WARNING,"Effect unlock",ex); }
    }
    @org.bukkit.event.EventHandler
    public void quit(org.bukkit.event.player.PlayerQuitEvent e) {
        UUID u=e.getPlayer().getUniqueId();
        clearOrbit(e.getPlayer());
        cache.remove(u); titles.remove(u); hats.remove(u);
        Run previous=sessions.get(u);
        if (previous!=null) Bukkit.getScheduler().runTaskLater(this,()->{
            if (Bukkit.getPlayer(u)==null) discard(u,previous);
        },24000L);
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

    private static int score(String objective,String key) {
        var obj=Bukkit.getScoreboardManager().getMainScoreboard().getObjective(objective);
        return obj==null?0:obj.getScore(key).getScore();
    }
    private static String kitName(int id) { return KIT_NAMES.getOrDefault(id,"职业 #"+id); }
    private static String clock(int s) { return "%d:%02d".formatted(s/60,s%60); }
    private final Map<UUID,Run> sessions=new HashMap<>();
    private static final class Run {
        final boolean arena;
        final int kit,kills,damage;
        final long started=System.nanoTime();
        int tilled,summonKills;
        final int instance;
        boolean done;
        Run(Player p) {
            arena=p.getScoreboardTags().contains("kitpvp.in_pve");
            instance=score("kitpvp.game",arena?"#arena_id":"#profile_round");
            kit=score("kitpvp.kit",p.getName());
            kills=p.getStatistic(arena?org.bukkit.Statistic.MOB_KILLS:org.bukkit.Statistic.PLAYER_KILLS);
            damage=p.getStatistic(org.bukkit.Statistic.DAMAGE_DEALT);
        }
    }
    private void discard(UUID u,Run previous) {
        if (!sessions.remove(u,previous)) return;
        try { profiles.run(u,"end",""); }
        catch (SQLException e) { getLogger().log(Level.WARNING,"Discard disconnected run",e); }
    }

    // Add only final blows with an explicit UUID binding. Never infer the owner from a recycled team.
    @org.bukkit.event.EventHandler(priority=org.bukkit.event.EventPriority.MONITOR,ignoreCancelled=true)
    public void summonKill(org.bukkit.event.entity.EntityDeathEvent event) {
        var victim=event.getEntity();
        if (!(victim instanceof Player) && !victim.getScoreboardTags().contains("kitpvp.pve_mob")) return;
        if (!(victim.getLastDamageCause() instanceof org.bukkit.event.entity.EntityDamageByEntityEvent last)) return;
        var source=last.getDamager();
        if (source instanceof org.bukkit.entity.Projectile shot && shot.getShooter() instanceof org.bukkit.entity.Entity shooter)
            source=shooter;
        var tags=source.getScoreboardTags();
        if (!tags.contains("kitpvp.owned") || tags.contains("kitpvp.pve_mob") || tags.contains("kitpvp.pve_wild")
                || tags.contains("kitpvp.burger_beast") || tags.contains("kitpvp.li_pig")) return;
        long[] bits=new long[2];
        for (int i=0;i<4;i++) {
            var obj=Bukkit.getScoreboardManager().getMainScoreboard().getObjective("kitpvp.uid"+i);
            if (obj==null) return;
            var part=obj.getScore(source.getUniqueId().toString());
            if (!part.isScoreSet()) return;
            bits[i/2]=(bits[i/2]<<32)|Integer.toUnsignedLong(part.getScore());
        }
        UUID owner=new UUID(bits[0],bits[1]);
        Run run=sessions.get(owner);
        if (run==null || run.done || owner.equals(victim.getUniqueId()) || Bukkit.getPlayer(owner)==null) return;
        if (victim instanceof Player other) {
            if (run.arena || !other.getScoreboardTags().contains("kitpvp.selected") || other.getScoreboardTags().contains("kitpvp.in_pve")) return;
        } else if (!run.arena) return;
        run.summonKills++;
    }

    private String summonNote(Run r) {
        return r.summonKills>0?"   召唤物补刀 "+r.summonKills:"";
    }
    private void result(UUID u,boolean won) throws SQLException {
        Player p=Bukkit.getPlayer(u);
        Run r=sessions.get(u);
        if (p==null || r==null || r.done) return;
        r.done=true;
        int seconds=Math.max(1,(int)((System.nanoTime()-r.started)/1_000_000_000L));
        profiles.star(u,r.kit);
        if (!r.arena) {
            String line=kitName(r.kit)+"   击杀 "+Math.max(0,p.getStatistic(org.bukkit.Statistic.PLAYER_KILLS)-r.kills)
                +"   阵亡 "+score("kitpvp.round_deaths",p.getName())+"   伤害 "
                +String.format(Locale.ROOT,"%.1f",Math.max(0,p.getStatistic(org.bukkit.Statistic.DAMAGE_DEALT)-r.damage)/10.0);
            p.sendMessage(Component.text("本局  ",GOLD).append(Component.text(line+summonNote(r),WHITE))
                .hoverEvent(Component.text("击杀与伤害按原版统计，部分召唤物、爆炸与间接伤害不计。")));
            return;
        }
        int wave=score("kitpvp.game","#pve_wave");
        int size=score("kitpvp.game","#pve_top");
        if (wave<1 || size<1) return;
        boolean solo=size==1;
        String mode=solo?"solo":"team";
        var old=profiles.finish(u,mode,wave,r.kit,seconds,won);
        // 疾跑者：竞技场 I 通关用时不超过 8 分钟（480 秒，单人/组队都算）
        if (won && seconds <= 480) profiles.run(u, "event", "pve_clear_fast");
        var line=Component.text((solo?"单人":"组队")+" · "+kitName(r.kit)+"   第 "+wave+" 波   "+clock(seconds)
            +"   击杀 "+Math.max(0,p.getStatistic(org.bukkit.Statistic.MOB_KILLS)-r.kills)+summonNote(r),WHITE);
        p.sendMessage(Component.text(won?"通关  ":"止步  ",won?GOLD:RED).append(line)
            .hoverEvent(Component.text("按原版生物击杀统计，部分召唤物击杀不计。")));
        if (won && old.best()==0)
            Bukkit.broadcast(Component.text("★ "+p.getName()+" 使用"+kitName(r.kit)+"首次"+(solo?"单人":"组队")+"通关竞技场 I · "+clock(seconds),GOLD));
        else if (won && seconds<old.best()) p.sendMessage(Component.text("刷新纪录！快了 "+(old.best()-seconds)+" 秒",GREEN));
        else if (!won && wave>old.wave()) p.sendMessage(Component.text("新的个人最远波次！",GREEN));
        p.sendMessage(link("再战 · "+kitName(r.kit),"/function kitpvp:pve/retry").append(Component.text("  "))
            .append(link("我的记录","/personal records")));
    }
    private void records(Player p) throws SQLException {
        p.sendMessage(Component.text("◇ 竞技场 I   个人记录",GOLD));
        for (String mode:List.of("solo","team")) {
            var r=profiles.record(p.getUniqueId(),mode);
            String best=r.best()>0?clock(r.best())+" · "+kitName(r.bestKit()):"尚未通关";
            String far=r.wave()>0?"第 "+r.wave()+" 波 · "+kitName(r.kit()):"暂无记录";
            p.sendMessage(Component.text(mode.equals("solo")?"单人  ":"组队  ",AQUA)
                .append(Component.text(far+"   最快 "+best,WHITE)));
        }
        p.sendMessage(link("返回竞技场","/function kitpvp:pve/menu"));
    }
    private void victory(Player p) {
        if (p==null) return;
        UUID u=p.getUniqueId();
        Run r=sessions.get(u);
        if (r==null || r.arena) return;
        p.addScoreboardTag("kitpvp.titled");
        String quote=switch(r.kit) {
            case 80 -> "谢幕了。";
            case 89 -> "今天的营业额不错。";
            case 34 -> "诸位，解甲归田吧。";
            case 72 -> "我的心已作出判决。";
            case 73 -> "风雪停了。";
            case 32 -> "现在安全了。";
            default -> "";
        };
        var msg=Component.text("✦ 胜者  ",GOLD).append(titles.getOrDefault(u,Component.empty()))
            .append(Component.text(p.getName()+"  ·  "+kitName(r.kit),YELLOW));
        msg=msg.append(Component.text("   "+Math.max(0,p.getStatistic(org.bukkit.Statistic.PLAYER_KILLS)-r.kills)
            +" 杀 / "+score("kitpvp.round_deaths",p.getName())+" 死   伤害 "
            +String.format(Locale.ROOT,"%.1f",Math.max(0,p.getStatistic(org.bukkit.Statistic.DAMAGE_DEALT)-r.damage)/10.0)
            +summonNote(r),WHITE));
        if (!quote.isEmpty() && java.util.concurrent.ThreadLocalRandom.current().nextBoolean())
            msg=msg.append(Component.text("  「"+quote+"」",GRAY));
        for (Player v:Bukkit.getOnlinePlayers()) if (!v.getScoreboardTags().contains("kitpvp.in_pve")) v.sendMessage(msg);
        String skin=cache.getOrDefault(u,Map.of()).entrySet().stream()
            .filter(e->e.getKey().startsWith("skin.") && kitIds.getOrDefault(e.getKey().substring(5),-1)==r.kit)
            .map(Map.Entry::getValue).findFirst().orElse("");
        int rgb=switch(skin) {
            case "skin.assassin.nightwalker" -> 0x7052C9;
            case "skin.burger.gold_manager" -> 0xFF392D;
            case "skin.tainted_farmer.zhaoan" -> 0xC570FF;
            case "skin.chaos.war_craft" -> 0xFF843E;
            default -> 0xFFCF50;
        };
        ring(p.getLocation(),rgb,18,1.15);
    }
    private void ring(org.bukkit.Location at,int rgb,int n,double radius) {
        var dust=new org.bukkit.Particle.DustOptions(org.bukkit.Color.fromRGB(rgb),1.3f);
        for (int i=0;i<n;i++) {
            double a=2*Math.PI*i/n;
            at.getWorld().spawnParticle(org.bukkit.Particle.REDSTONE,at.clone().add(radius*Math.cos(a),0.14,radius*Math.sin(a)),1,0,0,0,0,dust);
        }
    }
    @org.bukkit.event.EventHandler(priority=org.bukkit.event.EventPriority.MONITOR,ignoreCancelled=true)
    public void critical(org.bukkit.event.entity.EntityDamageByEntityEvent e) {
        if (!(e.getDamager() instanceof Player p) || !p.getScoreboardTags().contains("kitpvp.skin.warrior.gold_sentry")
                || score("kitpvp.kit",p.getName())!=1 || !e.isCritical() || e.getFinalDamage()<=0) return;
        p.getWorld().spawnParticle(org.bukkit.Particle.ITEM_CRACK,e.getEntity().getLocation().add(0,1,0),
            6,0.22,0.25,0.22,0.08,new org.bukkit.inventory.ItemStack(org.bukkit.Material.GOLD_NUGGET));
    }
    private void shade(Player p) {
        if (p==null) return;
        var at=p.getLocation();
        var right=at.clone(); right.setPitch(0);
        var axis=right.getDirection().rotateAroundY(Math.PI/2);
        var dust=new org.bukkit.Particle.DustOptions(org.bukkit.Color.fromRGB(0x241831),1.4f);
        for (double y=0.15;y<1.9;y+=0.15) {
            double width=y<0.8?0.13:y<1.45?0.29:0.18;
            for (int side:new int[]{-1,1})
                p.getWorld().spawnParticle(org.bukkit.Particle.REDSTONE,at.clone().add(axis.clone().multiply(width*side)).add(0,y,0),1,0,0,0,0,dust);
        }
    }

    private static final Map<String,String> EFFECT_NAMES=Map.of(
        "effect.stars","星尘","effect.fries","麦旋风","effect.souls","百鬼夜行",
        "effect.wheat","丰收","effect.orbit","无人之境","effect.veteran","老登");
    private static final Map<String,String> HINTS=Map.of(
        "effect.stars","使用九个星象职业分别完成对局","effect.fries","完成「麦门」",
        "effect.souls","幽灵和里·幽灵各赢一局","effect.wheat","使用农夫或里·农夫累计耕地 100 次",
        "effect.orbit","单人通关竞技场 I","effect.veteran","完成 100 场对战");
    private void checkEffects(UUID u) throws SQLException {
        for (String id:profiles.effects(u)) {
            Player p=Bukkit.getPlayer(u);
            if (p!=null) p.sendMessage(Component.text("解锁大厅特效 · "+name(id)+"  ",GREEN)
                .append(link("立即装备","/personal effect 0 "+id+" equip")));
        }
    }
    @org.bukkit.event.EventHandler(priority=org.bukkit.event.EventPriority.MONITOR,ignoreCancelled=true)
    public void till(org.bukkit.event.player.PlayerInteractEvent e) {
        if (e.getAction()!=org.bukkit.event.block.Action.RIGHT_CLICK_BLOCK || e.getClickedBlock()==null
                || e.getItem()==null || e.getItem().getType()!=org.bukkit.Material.IRON_HOE) return;
        var r=sessions.get(e.getPlayer().getUniqueId());
        if (r==null || r.done || (r.kit!=13 && r.kit!=34)) return;
        var b=e.getClickedBlock();
        if (b.getType()==org.bukkit.Material.FARMLAND) return;
        Bukkit.getScheduler().runTask(this,()->{ if (b.getType()==org.bukkit.Material.FARMLAND) r.tilled++; });
    }
    private boolean hidden(Player v) {
        return v.getPersistentDataContainer().has(new NamespacedKey(this,"hide_effects"),org.bukkit.persistence.PersistentDataType.BYTE);
    }
    private static final AttributeModifier ORBIT_GUARD=new AttributeModifier(
        UUID.fromString("32e23482-a3c2-4769-ac2d-29c400da6327"),"kitprofile.orbit",1.0,AttributeModifier.Operation.ADD_NUMBER);
    private final Set<UUID> orbitActive=new HashSet<>();
    private final Set<UUID> orbitPotion=new HashSet<>();

    private boolean inLobby(Player p) {
        var tags=p.getScoreboardTags();
        return p.getGameMode()==org.bukkit.GameMode.ADVENTURE && tags.contains("kitpvp.in_lobby")
            && !tags.contains("kitpvp.in_pve") && !tags.contains("kitpvp.in_trial") && !tags.contains("kitpvp.spectator");
    }
    private boolean orbit(Player p) {
        return "effect.orbit".equals(cache.getOrDefault(p.getUniqueId(),Map.of()).get("effect")) && inLobby(p);
    }
    private void syncOrbit(Player p) {
        if (!orbit(p)) { clearOrbit(p); return; }
        UUID id=p.getUniqueId();
        var kb=p.getAttribute(Attribute.GENERIC_KNOCKBACK_RESISTANCE);
        if (kb!=null && orbitActive.add(id)) kb.addTransientModifier(ORBIT_GUARD);
        var current=p.getPotionEffect(PotionEffectType.DAMAGE_RESISTANCE);
        if (current!=null && current.getAmplifier()>=4 &&
                (current.getAmplifier()>4 || current.isInfinite() || current.getDuration()>12)) return;
        if (p.addPotionEffect(new PotionEffect(PotionEffectType.DAMAGE_RESISTANCE,30,4,true,false,true)))
            orbitPotion.add(id);
    }
    private void clearOrbit(Player p) {
        UUID id=p.getUniqueId();
        if (orbitActive.remove(id)) {
            var kb=p.getAttribute(Attribute.GENERIC_KNOCKBACK_RESISTANCE);
            if (kb!=null) kb.removeModifier(ORBIT_GUARD);
        }
        if (!orbitPotion.remove(id)) return;
        var effect=p.getPotionEffect(PotionEffectType.DAMAGE_RESISTANCE);
        if (effect!=null && effect.getAmplifier()==4 && !effect.isInfinite() && effect.getDuration()<=30
                && effect.isAmbient() && !effect.hasParticles())
            p.removePotionEffect(PotionEffectType.DAMAGE_RESISTANCE);
    }
    @org.bukkit.event.EventHandler(priority=org.bukkit.event.EventPriority.MONITOR,ignoreCancelled=true)
    public void leaveLobby(org.bukkit.event.player.PlayerGameModeChangeEvent event) {
        if (event.getNewGameMode()!=org.bukkit.GameMode.ADVENTURE) clearOrbit(event.getPlayer());
    }
    @org.bukkit.event.EventHandler(ignoreCancelled=true)
    public void stopLobbyKnockback(com.destroystokyo.paper.event.entity.EntityKnockbackByEntityEvent event) {
        if (event.getEntity() instanceof Player p && orbit(p)) event.setCancelled(true);
    }

    private int phase;
    private void lobbyParticles() {
        phase++;
        for (Player p:Bukkit.getOnlinePlayers()) syncOrbit(p);
        var lobby=Bukkit.getOnlinePlayers().stream().filter(this::inLobby).toList();
        for (Player p:lobby) {
            String effect=cache.getOrDefault(p.getUniqueId(),Map.of()).get("effect");
            if (effect==null) continue;
            var loc=p.getLocation().add(0,0.15,0);
            org.bukkit.Particle type;
            switch (effect) {
                case "effect.stars" -> type=org.bukkit.Particle.END_ROD;
                case "effect.fries" -> { type=org.bukkit.Particle.WAX_ON; loc.add(Math.cos(phase)*0.6,0.7,Math.sin(phase)*0.6); }
                case "effect.souls" -> { type=org.bukkit.Particle.SOUL_FIRE_FLAME; loc.subtract(loc.getDirection().setY(0).multiply(0.5)); }
                case "effect.wheat" -> type=org.bukkit.Particle.VILLAGER_HAPPY;
                case "effect.orbit" -> { type=org.bukkit.Particle.END_ROD; loc.add(Math.cos(phase*0.6),0.8,Math.sin(phase*0.6)); }
                case "effect.veteran" -> { if (phase%8!=0) continue; type=org.bukkit.Particle.VILLAGER_ANGRY; loc.add(0,2,0); }
                default -> { continue; }
            }
            for (Player v:lobby) if (v.getWorld()==p.getWorld() && v.getLocation().distanceSquared(loc)<576
                    && (v==p || (!hidden(v) && v.canSee(p)))) v.spawnParticle(type,loc,1,0.12,0.06,0.12,0.005);
        }
    }

    @org.bukkit.event.EventHandler(ignoreCancelled=true)
    public void shellChild(org.bukkit.event.entity.CreatureSpawnEvent event) {
        if (!(event.getEntity() instanceof org.bukkit.entity.Shulker shell)
            || !event.getSpawnReason().name().equals("BREEDING") || score("kitpvp.game","#pve")==0) return;
        for (var nearby:shell.getNearbyEntities(10,10,10))
            if (nearby instanceof org.bukkit.entity.Shulker && nearby.getScoreboardTags().contains("kitpvp.pve_mob")) {
                shell.addScoreboardTag("kitpvp.pve_mob");
                break;
            }
    }
    @org.bukkit.event.EventHandler(ignoreCancelled=true)
    public void shellShot(org.bukkit.event.entity.ProjectileLaunchEvent event) {
        if (event.getEntity() instanceof org.bukkit.entity.ShulkerBullet bullet
                && bullet.getShooter() instanceof org.bukkit.entity.Shulker owner
                && owner.getScoreboardTags().contains("kitpvp.pve_mob"))
            bullet.addScoreboardTag("kitpvp.arena_shell_shot");
    }

    // Arena chunks stay loaded during play. Remove escaped tagged shells when a dormant chunk comes back.
    @org.bukkit.event.EventHandler
    public void shells(org.bukkit.event.world.EntitiesLoadEvent e) {
        for (var entity:e.getEntities()) if ((entity instanceof org.bukkit.entity.Shulker
                && entity.getScoreboardTags().contains("kitpvp.pve_mob"))
                || entity.getScoreboardTags().contains("kitpvp.arena_shell_shot")) {
            var l=entity.getLocation();
            if (score("kitpvp.game","#pve")==0 || l.getX()<984 || l.getX()>=1024
                    || l.getY()<39 || l.getY()>=71 || l.getZ()<984 || l.getZ()>=1018)
                entity.remove();
        }
    }

    private Component link(String text,String cmd) {
        return Component.text("[ " + text + " ]",AQUA).clickEvent(ClickEvent.runCommand(cmd));
    }
    private String name(String id) { return getConfig().getString("names."+id,EFFECT_NAMES.getOrDefault(id,id)); }
    private String goalName(Profiles.Goal g) {
        return getConfig().getString("achievements."+g.id()+".name",g.id());
    }
    private List<Profiles.Goal> visibleGoals() {
        return goals.stream().filter(g->!g.hidden()).toList();
    }
    private String goalLink(Profiles.Goal g) {
        var section=visibleGoals().stream().filter(x->group(x).equals(group(g))).toList();
        return "/personal "+group(g)+" "+(section.indexOf(g)/6);
    }
    private void menu(Player p,String[] args) throws SQLException {
        UUID u=p.getUniqueId();
        String tab=args.length==0 ? "" : args[0];
        if (tab.equals("records")) { records(p); return; }
        if (tab.equals("effect") && args.length==2 && args[1].equals("toggle")) {
            var key=new NamespacedKey(this,"hide_effects");
            if (hidden(p)) p.getPersistentDataContainer().remove(key);
            else p.getPersistentDataContainer().set(key,org.bukkit.persistence.PersistentDataType.BYTE,(byte)1);
            args=new String[]{"effect"};
        }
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
            for (var g:goals) if (!g.hidden() && profiles.progress(u,g.id())>=g.target()) {
                counts.merge(group(g),1,Integer::sum); total++;
            }
            p.sendMessage(Component.text("◇ 成就   "+total+" / "+visibleGoals().size(),GOLD));
            for (String k:List.of("a","b","p")) {
                long n=visibleGoals().stream().filter(g->group(g).equals(k)).count();
                if (n==0) continue;
                String label=k.equals("a")?"综合成就":k.equals("b")?"职业成就":"竞技场成就";
                p.sendMessage(link(label,"/personal "+k).append(Component.text("  "+counts.getOrDefault(k,0)+" / "+n,GRAY)));
            }
            p.sendMessage(link("返回个性化","/personal"));
            return;
        }
        boolean achievements=Set.of("a","b","p").contains(tab);
        var section=visibleGoals().stream().filter(g->group(g).equals(tab)).toList();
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
        if (tab.equals("effect")) p.sendMessage(Component.text("无人之境 · 在大厅获得抗性提升 V 和免击退。",GRAY));
        if (tab.equals("effect")) p.sendMessage(link(hidden(p)?"显示其他人的特效":"隐藏其他人的特效","/personal effect toggle"));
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
                    var sources=goals.stream().filter(g->!g.hidden() && g.rewards().contains(item)).toList();
                    p.sendMessage(Component.text("未解锁 · "+name(item)+"  ",GRAY).append(sources.isEmpty()
                        ? Component.text(getConfig().getString("hints."+item,HINTS.getOrDefault(item,"活动赠送")),GRAY)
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
