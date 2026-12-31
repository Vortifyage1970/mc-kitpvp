# 由 tools/gen_cleanup.py 从所有 summon 的 Tags 自动生成 —— 不要手改，改完跑一次工具。
# 每新增一种带 tag 的召唤物，重跑本工具即可；check.py 会拦「忘了重跑」的情况。

# ---- 必须先删（顺序有意义，见每行后面的理由）----
# 守卫：先删守卫，再让本体消失，否则会触发 threshold_death
kill @e[tag=kitpvp.earth_threshold_guard,predicate=!kitpvp:active_arena]
# 守卫：同上（hydrator_death）
kill @e[tag=kitpvp.earth_hydrator_guard,predicate=!kitpvp:active_arena]
# 时钟：先删时钟，本体消失后不再续播报
kill @e[tag=kitpvp.earth_leaker_clock,predicate=!kitpvp:active_arena]

# ---- 其余按 tag 清（148 个；来源写在每行上面的注释里）----
# kitpvp.arena_farmer  <- boss, leader_small, stone, wood
kill @e[tag=kitpvp.arena_farmer,predicate=!kitpvp:active_arena]
# kitpvp.arena_leader  <- boss, leader_small
kill @e[tag=kitpvp.arena_leader,predicate=!kitpvp:active_arena]
# kitpvp.arena_stone  <- stone
kill @e[tag=kitpvp.arena_stone,predicate=!kitpvp:active_arena]
# kitpvp.arena_wood  <- wood
kill @e[tag=kitpvp.arena_wood,predicate=!kitpvp:active_arena]
# kitpvp.arsonist_fire  <- place_one
kill @e[tag=kitpvp.arsonist_fire,predicate=!kitpvp:active_arena]
# kitpvp.assassin_token  <- give_item
kill @e[tag=kitpvp.assassin_token,predicate=!kitpvp:active_arena]
# kitpvp.bomb  <- bomber_big, bomber_fake, bomber_nuke, bomber_small, bomber_track
kill @e[tag=kitpvp.bomb,predicate=!kitpvp:active_arena]
# kitpvp.bomb_big  <- bomber_big
kill @e[tag=kitpvp.bomb_big,predicate=!kitpvp:active_arena]
# kitpvp.bomb_big_token  <- give_big
kill @e[tag=kitpvp.bomb_big_token,predicate=!kitpvp:active_arena]
# kitpvp.bomb_fake  <- bomber_fake
kill @e[tag=kitpvp.bomb_fake,predicate=!kitpvp:active_arena]
# kitpvp.bomb_fake_token  <- give_fake
kill @e[tag=kitpvp.bomb_fake_token,predicate=!kitpvp:active_arena]
# kitpvp.bomb_nuke  <- bomber_nuke
kill @e[tag=kitpvp.bomb_nuke,predicate=!kitpvp:active_arena]
# kitpvp.bomb_nuke_token  <- give_nuke
kill @e[tag=kitpvp.bomb_nuke_token,predicate=!kitpvp:active_arena]
# kitpvp.bomb_rider  <- bomber_track
kill @e[tag=kitpvp.bomb_rider,predicate=!kitpvp:active_arena]
# kitpvp.bomb_small  <- bomber_small
kill @e[tag=kitpvp.bomb_small,predicate=!kitpvp:active_arena]
# kitpvp.bomb_small_token  <- give_small
kill @e[tag=kitpvp.bomb_small_token,predicate=!kitpvp:active_arena]
# kitpvp.bomb_token  <- give_big, give_fake, give_nuke, give_small, give_track
kill @e[tag=kitpvp.bomb_token,predicate=!kitpvp:active_arena]
# kitpvp.bomb_track  <- bomber_track
kill @e[tag=kitpvp.bomb_track,predicate=!kitpvp:active_arena]
# kitpvp.bomb_track_token  <- give_track
kill @e[tag=kitpvp.bomb_track_token,predicate=!kitpvp:active_arena]
# kitpvp.burger_beast  <- burger_beast
kill @e[tag=kitpvp.burger_beast,predicate=!kitpvp:active_arena]
# kitpvp.carson_boom  <- boom_one
kill @e[tag=kitpvp.carson_boom,predicate=!kitpvp:active_arena]
# kitpvp.carson_exp  <- summon_skeleton_tnt
kill @e[tag=kitpvp.carson_exp,predicate=!kitpvp:active_arena]
# kitpvp.carson_thug  <- summon_skeleton_fire, summon_skeleton_tnt, summon_zombie_baby, summon_zombie_shield
kill @e[tag=kitpvp.carson_thug,predicate=!kitpvp:active_arena]
# kitpvp.carson_token  <- give_egg
kill @e[tag=kitpvp.carson_token,predicate=!kitpvp:active_arena]
# kitpvp.civil_token  <- give_demon_token
kill @e[tag=kitpvp.civil_token,predicate=!kitpvp:active_arena]
# kitpvp.cizhi_token  <- give_token
kill @e[tag=kitpvp.cizhi_token,predicate=!kitpvp:active_arena]
# kitpvp.cz_target  <- pull
kill @e[tag=kitpvp.cz_target,predicate=!kitpvp:active_arena]
# kitpvp.debug_dummy  <- dummy
kill @e[tag=kitpvp.debug_dummy,predicate=!kitpvp:active_arena]
# kitpvp.earth_atrain  <- earth_atrain
kill @e[tag=kitpvp.earth_atrain,predicate=!kitpvp:active_arena]
# kitpvp.earth_boat1  <- earth_boatman_wet
kill @e[tag=kitpvp.earth_boat1,predicate=!kitpvp:active_arena]
# kitpvp.earth_boatman1  <- earth_boatman_wet
kill @e[tag=kitpvp.earth_boatman1,predicate=!kitpvp:active_arena]
# kitpvp.earth_bomb  <- earth_big_bomb, earth_tracker_bomb
kill @e[tag=kitpvp.earth_bomb,predicate=!kitpvp:active_arena]
# kitpvp.earth_cart_boat  <- earth_minecart, earth_minecart_plain
kill @e[tag=kitpvp.earth_cart_boat,predicate=!kitpvp:active_arena]
# kitpvp.earth_disruptor  <- earth_disruptor
kill @e[tag=kitpvp.earth_disruptor,predicate=!kitpvp:active_arena]
# kitpvp.earth_dominion  <- earth_dominion
kill @e[tag=kitpvp.earth_dominion,predicate=!kitpvp:active_arena]
# kitpvp.earth_explainer  <- earth_explainer
kill @e[tag=kitpvp.earth_explainer,predicate=!kitpvp:active_arena]
# kitpvp.earth_farmer  <- earth_farmer
kill @e[tag=kitpvp.earth_farmer,predicate=!kitpvp:active_arena]
# kitpvp.earth_firework  <- dominion_firework
kill @e[tag=kitpvp.earth_firework,predicate=!kitpvp:active_arena]
# kitpvp.earth_fw_mark  <- dominion_firework
kill @e[tag=kitpvp.earth_fw_mark,predicate=!kitpvp:active_arena]
# kitpvp.earth_gatherer  <- earth_gatherer
kill @e[tag=kitpvp.earth_gatherer,predicate=!kitpvp:active_arena]
# kitpvp.earth_grass  <- earth_grass
kill @e[tag=kitpvp.earth_grass,predicate=!kitpvp:active_arena]
# kitpvp.earth_hacker  <- earth_hacker
kill @e[tag=kitpvp.earth_hacker,predicate=!kitpvp:active_arena]
# kitpvp.earth_hogrider  <- earth_hogrider
kill @e[tag=kitpvp.earth_hogrider,predicate=!kitpvp:active_arena]
# kitpvp.earth_hogrider_mount  <- earth_hogrider
kill @e[tag=kitpvp.earth_hogrider_mount,predicate=!kitpvp:active_arena]
# kitpvp.earth_hydrator  <- earth_hydrator
kill @e[tag=kitpvp.earth_hydrator,predicate=!kitpvp:active_arena]
# kitpvp.earth_ilsacul  <- earth_ilsacul, li_pig_copy
kill @e[tag=kitpvp.earth_ilsacul,predicate=!kitpvp:active_arena]
# kitpvp.earth_leaker  <- earth_leaker
kill @e[tag=kitpvp.earth_leaker,predicate=!kitpvp:active_arena]
# kitpvp.earth_leaker_1  <- earth_leaker
kill @e[tag=kitpvp.earth_leaker_1,predicate=!kitpvp:active_arena]
# kitpvp.earth_leaker_2  <- earth_leaker
kill @e[tag=kitpvp.earth_leaker_2,predicate=!kitpvp:active_arena]
# kitpvp.earth_leaker_3  <- earth_leaker
kill @e[tag=kitpvp.earth_leaker_3,predicate=!kitpvp:active_arena]
# kitpvp.earth_levitate  <- earth_ascend
kill @e[tag=kitpvp.earth_levitate,predicate=!kitpvp:active_arena]
# kitpvp.earth_minecart  <- earth_minecart, earth_minecart_plain
kill @e[tag=kitpvp.earth_minecart,predicate=!kitpvp:active_arena]
# kitpvp.earth_minecart_boat  <- earth_minecart, earth_minecart_plain
kill @e[tag=kitpvp.earth_minecart_boat,predicate=!kitpvp:active_arena]
# kitpvp.earth_minion  <- earth_ascend, earth_astronaut, earth_atrain, earth_axe, earth_big_bomb, earth_boatman_wet, earth_brick_fire, earth_brick_knockback, earth_dispenser, earth_disruptor, earth_dominion, earth_explainer, earth_farmer, earth_fisher1, earth_fisher2, earth_forester, earth_gatherer, earth_ghost_minion, earth_grass, earth_grass_pop, earth_hacker, earth_hogrider, earth_hydrator, earth_ilsacul, earth_leaker, earth_mercury, earth_minecart, earth_minecart_plain, earth_qin, earth_retainer, earth_sheep, earth_skater, earth_stone, earth_target, earth_threshold, earth_tracker_bomb, earth_turret, li_pig_copy
kill @e[tag=kitpvp.earth_minion,predicate=!kitpvp:active_arena]
# kitpvp.earth_mount  <- earth_boatman_wet, earth_fisher1, earth_fisher2, earth_minecart, earth_minecart_plain, earth_qin, earth_retainer
kill @e[tag=kitpvp.earth_mount,predicate=!kitpvp:active_arena]
# kitpvp.earth_qin  <- earth_qin
kill @e[tag=kitpvp.earth_qin,predicate=!kitpvp:active_arena]
# kitpvp.earth_qin_bear  <- earth_qin
kill @e[tag=kitpvp.earth_qin_bear,predicate=!kitpvp:active_arena]
# kitpvp.earth_retainer  <- earth_retainer
kill @e[tag=kitpvp.earth_retainer,predicate=!kitpvp:active_arena]
# kitpvp.earth_retainer_mount  <- earth_retainer
kill @e[tag=kitpvp.earth_retainer_mount,predicate=!kitpvp:active_arena]
# kitpvp.earth_sheep  <- earth_sheep
kill @e[tag=kitpvp.earth_sheep,predicate=!kitpvp:active_arena]
# kitpvp.earth_skater  <- earth_skater
kill @e[tag=kitpvp.earth_skater,predicate=!kitpvp:active_arena]
# kitpvp.earth_threshold  <- earth_threshold
kill @e[tag=kitpvp.earth_threshold,predicate=!kitpvp:active_arena]
# kitpvp.earth_token  <- give_egg
kill @e[tag=kitpvp.earth_token,predicate=!kitpvp:active_arena]
# kitpvp.earth_tracker  <- earth_tracker_bomb
kill @e[tag=kitpvp.earth_tracker,predicate=!kitpvp:active_arena]
# kitpvp.ench_bench  <- apply_sword_fire_aspect, apply_sword_knockback, apply_sword_sharpness, apply_sword_smite, apply_sword_sweeping, en_aqua_affinity, en_blast_protection, en_depth_strider, en_feather_falling, en_fire_protection, en_frost_walker, en_projectile_protection, en_protection, en_respiration, en_soul_speed, en_swift_sneak, en_thorns
kill @e[tag=kitpvp.ench_bench,predicate=!kitpvp:active_arena]
# kitpvp.fisher_token  <- give_egg
kill @e[tag=kitpvp.fisher_token,predicate=!kitpvp:active_arena]
# kitpvp.fresh_wolf  <- wolves
kill @e[tag=kitpvp.fresh_wolf,predicate=!kitpvp:active_arena]
# kitpvp.frost_drone  <- refill_ur_bee, uranus, uranus_spawn
kill @e[tag=kitpvp.frost_drone,predicate=!kitpvp:active_arena]
# kitpvp.gatherer_self  <- earth_gatherer
kill @e[tag=kitpvp.gatherer_self,predicate=!kitpvp:active_arena]
# kitpvp.ghost_minion  <- ghost_minion
kill @e[tag=kitpvp.ghost_minion,predicate=!kitpvp:active_arena]
# kitpvp.halley_token  <- give_egg
kill @e[tag=kitpvp.halley_token,predicate=!kitpvp:active_arena]
# kitpvp.li_bomb  <- boom5, boom8
kill @e[tag=kitpvp.li_bomb,predicate=!kitpvp:active_arena]
# kitpvp.li_pig  <- earth_ilsacul, give_egg, li_apply, li_pig_copy
kill @e[tag=kitpvp.li_pig,predicate=!kitpvp:active_arena]
# kitpvp.mars_controller  <- giant_spawn
kill @e[tag=kitpvp.mars_controller,predicate=!kitpvp:active_arena]
# kitpvp.mars_giant  <- giant_spawn
kill @e[tag=kitpvp.mars_giant,predicate=!kitpvp:active_arena]
# kitpvp.mars_token  <- mars
kill @e[tag=kitpvp.mars_token,predicate=!kitpvp:active_arena]
# kitpvp.mars_wild  <- earth_grass_pop, spawn_batch, wild_random
kill @e[tag=kitpvp.mars_wild,predicate=!kitpvp:active_arena]
# kitpvp.new_puppet  <- spawn
kill @e[tag=kitpvp.new_puppet,predicate=!kitpvp:active_arena]
# kitpvp.otto_wolf  <- wolves
kill @e[tag=kitpvp.otto_wolf,predicate=!kitpvp:active_arena]
# kitpvp.pluto_parrot  <- pluto_parrot
kill @e[tag=kitpvp.pluto_parrot,predicate=!kitpvp:active_arena]
# kitpvp.puppet  <- spawn
kill @e[tag=kitpvp.puppet,predicate=!kitpvp:active_arena]
# kitpvp.pve_ally  <- bomber_big, bomber_fake, bomber_nuke, bomber_small, boom_one, venus_bomb, venus_end
kill @e[tag=kitpvp.pve_ally,predicate=!kitpvp:active_arena]
# kitpvp.pve_boss  <- boss
kill @e[tag=kitpvp.pve_boss,predicate=!kitpvp:active_arena]
# kitpvp.pve_mob  <- boss, leader_small, skeleton, stone, wood, zombie
kill @e[tag=kitpvp.pve_mob,predicate=!kitpvp:active_arena]
# kitpvp.pve_wild  <- burger_beast, earth_grass_pop, spawn_batch
kill @e[tag=kitpvp.pve_wild,predicate=!kitpvp:active_arena]
# kitpvp.soul_bomb_token  <- give
kill @e[tag=kitpvp.soul_bomb_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_carson_marker  <- carson_place
kill @e[tag=kitpvp.soul_carson_marker,predicate=!kitpvp:active_arena]
# kitpvp.soul_carson_token  <- give
kill @e[tag=kitpvp.soul_carson_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_cizhi_token  <- give
kill @e[tag=kitpvp.soul_cizhi_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_drone  <- uranus_spawn
kill @e[tag=kitpvp.soul_drone,predicate=!kitpvp:active_arena]
# kitpvp.soul_earth_marker  <- earth_apply
kill @e[tag=kitpvp.soul_earth_marker,predicate=!kitpvp:active_arena]
# kitpvp.soul_ep_token  <- give
kill @e[tag=kitpvp.soul_ep_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_farm_leader  <- soul_farm_leader
kill @e[tag=kitpvp.soul_farm_leader,predicate=!kitpvp:active_arena]
# kitpvp.soul_farm_token  <- give
kill @e[tag=kitpvp.soul_farm_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_fisher_token  <- give
kill @e[tag=kitpvp.soul_fisher_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_halley_token  <- give
kill @e[tag=kitpvp.soul_halley_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_li_pig  <- li_apply
kill @e[tag=kitpvp.soul_li_pig,predicate=!kitpvp:active_arena]
# kitpvp.soul_mars_controller  <- mars_spawn
kill @e[tag=kitpvp.soul_mars_controller,predicate=!kitpvp:active_arena]
# kitpvp.soul_mars_giant  <- mars_spawn
kill @e[tag=kitpvp.soul_mars_giant,predicate=!kitpvp:active_arena]
# kitpvp.soul_mars_token  <- give
kill @e[tag=kitpvp.soul_mars_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_mars_wild  <- earth_grass_pop, spawn_batch
kill @e[tag=kitpvp.soul_mars_wild,predicate=!kitpvp:active_arena]
# kitpvp.soul_mercury_token  <- give
kill @e[tag=kitpvp.soul_mercury_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_pos  <- start
kill @e[tag=kitpvp.soul_pos,predicate=!kitpvp:active_arena]
# kitpvp.soul_potion_token  <- give
kill @e[tag=kitpvp.soul_potion_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_slime_token  <- give
kill @e[tag=kitpvp.soul_slime_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_sun_token  <- give
kill @e[tag=kitpvp.soul_sun_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_tamer_animal  <- tamer_animal
kill @e[tag=kitpvp.soul_tamer_animal,predicate=!kitpvp:active_arena]
# kitpvp.soul_tamer_marker  <- tamer_apply
kill @e[tag=kitpvp.soul_tamer_marker,predicate=!kitpvp:active_arena]
# kitpvp.soul_tamer_token  <- give
kill @e[tag=kitpvp.soul_tamer_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_tamer_wolf  <- tamer_wave
kill @e[tag=kitpvp.soul_tamer_wolf,predicate=!kitpvp:active_arena]
# kitpvp.soul_tank_token  <- give
kill @e[tag=kitpvp.soul_tank_token,predicate=!kitpvp:active_arena]
# kitpvp.soul_venus_bomb  <- venus_end
kill @e[tag=kitpvp.soul_venus_bomb,predicate=!kitpvp:active_arena]
# kitpvp.soul_venus_dog  <- venus_apply
kill @e[tag=kitpvp.soul_venus_dog,predicate=!kitpvp:active_arena]
# kitpvp.soul_venus_token  <- give
kill @e[tag=kitpvp.soul_venus_token,predicate=!kitpvp:active_arena]
# kitpvp.spawn_anchor  <- spawn_1, spawn_2, spawn_3, spawn_4, spawn_5, spawn_6, spawn_7, spawn_8, spawn_9
kill @e[tag=kitpvp.spawn_anchor,predicate=!kitpvp:active_arena]
# kitpvp.sun_flare_token  <- give_flare
kill @e[tag=kitpvp.sun_flare_token,predicate=!kitpvp:active_arena]
# kitpvp.sun_spot_token  <- give_spot
kill @e[tag=kitpvp.sun_spot_token,predicate=!kitpvp:active_arena]
# kitpvp.tainted_fisher_blue_token  <- give_blue
kill @e[tag=kitpvp.tainted_fisher_blue_token,predicate=!kitpvp:active_arena]
# kitpvp.tainted_fisher_domain_token  <- give_domain
kill @e[tag=kitpvp.tainted_fisher_domain_token,predicate=!kitpvp:active_arena]
# kitpvp.tamer_wolf  <- give_egg
kill @e[tag=kitpvp.tamer_wolf,predicate=!kitpvp:active_arena]
# kitpvp.tank_token  <- give_egg
kill @e[tag=kitpvp.tank_token,predicate=!kitpvp:active_arena]
# kitpvp.tep_a  <- portal_place
kill @e[tag=kitpvp.tep_a,predicate=!kitpvp:active_arena]
# kitpvp.tep_b  <- portal_place
kill @e[tag=kitpvp.tep_b,predicate=!kitpvp:active_arena]
# kitpvp.tep_p  <- portal_place
kill @e[tag=kitpvp.tep_p,predicate=!kitpvp:active_arena]
# kitpvp.tep_portal  <- portal_place
kill @e[tag=kitpvp.tep_portal,predicate=!kitpvp:active_arena]
# kitpvp.tep_r  <- portal_place
kill @e[tag=kitpvp.tep_r,predicate=!kitpvp:active_arena]
# kitpvp.test_dummy  <- zombie_iron_armor, zombie_iron_helmet
kill @e[tag=kitpvp.test_dummy,predicate=!kitpvp:active_arena]
# kitpvp.tf_leader  <- soul_farm_leader, tainted_farmer_leader
kill @e[tag=kitpvp.tf_leader,predicate=!kitpvp:active_arena]
# kitpvp.tf_stone  <- tainted_farmer_stone
kill @e[tag=kitpvp.tf_stone,predicate=!kitpvp:active_arena]
# kitpvp.tf_wood  <- tainted_farmer_wood
kill @e[tag=kitpvp.tf_wood,predicate=!kitpvp:active_arena]
# kitpvp.token_core  <- give_token_core
kill @e[tag=kitpvp.token_core,predicate=!kitpvp:active_arena]
# kitpvp.token_turret  <- give_token_turret
kill @e[tag=kitpvp.token_turret,predicate=!kitpvp:active_arena]
# kitpvp.trap_boom_mob  <- trigger_boom
kill @e[tag=kitpvp.trap_boom_mob,predicate=!kitpvp:active_arena]
# kitpvp.trap_worm  <- trap_worm, trigger_worm
kill @e[tag=kitpvp.trap_worm,predicate=!kitpvp:active_arena]
# kitpvp.tt_minion  <- tainted_tamer_blaze, tainted_tamer_creeper, tainted_tamer_skeleton, tainted_tamer_vex, tainted_tamer_vindicator, tainted_tamer_witch, tainted_tamer_zombie
kill @e[tag=kitpvp.tt_minion,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn  <- give1, give2
kill @e[tag=kitpvp.tt_spawn,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn_blaze  <- give2
kill @e[tag=kitpvp.tt_spawn_blaze,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn_creeper  <- give1
kill @e[tag=kitpvp.tt_spawn_creeper,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn_skeleton  <- give1
kill @e[tag=kitpvp.tt_spawn_skeleton,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn_vex  <- give2
kill @e[tag=kitpvp.tt_spawn_vex,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn_vindicator  <- give2
kill @e[tag=kitpvp.tt_spawn_vindicator,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn_witch  <- give2
kill @e[tag=kitpvp.tt_spawn_witch,predicate=!kitpvp:active_arena]
# kitpvp.tt_spawn_zombie  <- give1
kill @e[tag=kitpvp.tt_spawn_zombie,predicate=!kitpvp:active_arena]
# kitpvp.turret  <- turret
kill @e[tag=kitpvp.turret,predicate=!kitpvp:active_arena]
# kitpvp.venus_bomb_creeper  <- venus_bomb
kill @e[tag=kitpvp.venus_bomb_creeper,predicate=!kitpvp:active_arena]
# kitpvp.venus_dog  <- venus_dog
kill @e[tag=kitpvp.venus_dog,predicate=!kitpvp:active_arena]
# kitpvp.venus_token  <- give_arm, give_bomb, give_chill
kill @e[tag=kitpvp.venus_token,predicate=!kitpvp:active_arena]
# kitpvp.werewolf_token  <- give_egg
kill @e[tag=kitpvp.werewolf_token,predicate=!kitpvp:active_arena]
