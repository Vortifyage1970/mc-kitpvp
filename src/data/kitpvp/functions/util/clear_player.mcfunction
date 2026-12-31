execute if entity @s[tag=kitpvp.pve_queued] run scoreboard players set @s kitpvp.pve 0
tag @s remove kitpvp.pve_queued
scoreboard players set @s kitpvp.frost 0
tag @s remove kitpvp.frozen
scoreboard players set @s kitpvp.thaw 0
# 把 @s 清到干净初始状态：背包 / 效果 / 经验 / tag / 分数 / 属性，最后回冒险模式。
# 会清掉 kitpvp.kit——调用方（kit/*）清完立刻写回本职业编号，不是 bug。
# 刻意不清 kitpvp.joined（清了 join 会重复触发）与 kitpvp.in_lobby（on_death 的位置判定依赖它）。
clear @s
effect clear @s
xp set @s 0 points
xp set @s 0 levels

execute unless score #state kitpvp.game matches 1 run gamemode adventure @s

ride @s dismount

tag @s remove kitpvp.otto_chime
tag @s remove kitpvp.downed
tag @s remove kitpvp.double_soul
tag @s remove kitpvp.selected
tag @s remove kitpvp.invincible
tag @s remove kitpvp.sudden_death
tag @s remove kitpvp.spectator
tag @s remove kitpvp.respawn_pending
tag @s remove kitpvp.death_immune
tag @s remove kitpvp.keep_inventory
tag @s remove kitpvp.shield_held
tag @s remove kitpvp.assassin_hidden
tag @s remove kitpvp.pirate_reload_cd
tag @s remove kitpvp.tank_handout
tag @s remove kitpvp.assassin_handout
tag @s remove kitpvp.fisher_handout
tag @s remove kitpvp.tainted_fisher_cang
tag @s remove kitpvp.tainted_fisher_domain
tag @s remove kitpvp.tainted_fisher_handout
tag @s remove kitpvp.tainted_fisher_self
tag @s remove kitpvp.sun_flare
tag @s remove kitpvp.sun_self
tag @s remove kitpvp.alchemist_elixir_used
tag @s remove kitpvp.tainted_alchemist_elixir_used
tag @s remove kitpvp.chaos_alchemist_elixir_used
tag @s remove kitpvp.venus_dog_dead
tag @s remove kitpvp.civil_demon
tag @s remove kitpvp.hold_cb
tag @s remove kitpvp.hold_cb_prev
tag @s remove kitpvp.hold_pa
tag @s remove kitpvp.hold_pa_prev
tag @s remove kitpvp.hold_pa_drink
tag @s remove kitpvp.hold_pa_drink_prev
tag @s remove kitpvp.hold_ta
tag @s remove kitpvp.hold_ta_prev
tag @s remove kitpvp.hold_ta_drink
tag @s remove kitpvp.hold_ta_drink_prev
tag @s remove kitpvp.hold_ca
tag @s remove kitpvp.hold_ca_prev
tag @s remove kitpvp.hold_ca_drink
tag @s remove kitpvp.hold_ca_drink_prev
tag @s remove kitpvp.in_water
tag @s remove kitpvp.ready
tag @s remove kitpvp.ready_pending

# 只有正在离开金星职业的玩家才清理自己的舔狗；其他职业的 vtid 可能与金星玩家重合
execute if score @s kitpvp.kit matches 67 run function kitpvp:skill/venus/despawn
execute if score @s kitpvp.kit matches 71 run function kitpvp:skill/pluto/despawn
scoreboard players set @s kitpvp.parrot_miss 0

function kitpvp:player/release_hud
scoreboard players set @s kitpvp.kit 0
scoreboard players set @s kitpvp.cd 0
scoreboard players set @s kitpvp.cd2 0
scoreboard players set @s kitpvp.inv 0
scoreboard players operation @s kitpvp.death_seen = @s kitpvp.death_detect
scoreboard players set @s kitpvp.item 0
scoreboard players set @s kitpvp.lives 3
scoreboard players set @s kitpvp.kills 0
scoreboard players set @s kitpvp.deaths 0
scoreboard players set @s kitpvp.alive 1
# 出生点编号每局由 map/*/spawn_N 重写，先归零（见 04 §十一）
scoreboard players set @s kitpvp.spawn_slot 0
function kitpvp:player/sync_usage
scoreboard players set @s kitpvp.soul_rand 0
scoreboard players set @s kitpvp.soul_next 0
scoreboard players set @s kitpvp.soul_bow_timer 0
scoreboard players set @s kitpvp.soul_pirate_timer 0
scoreboard players set @s kitpvp.soul_fisher_timer 0
scoreboard players set @s kitpvp.soul_zombie_timer 0
# 新增魂石：计时归零 + 摘状态（药剂师魂石顺手收走背包里剩下的魂石药水）
scoreboard players set @s kitpvp.soul_potion_timer 0
tag @s remove kitpvp.soul_potion_active
clear @s minecraft:splash_potion{KitSoulPotion:1b}
clear @s minecraft:potion{KitSoulPotion:1b}
scoreboard players set @s kitpvp.soul_carson_timer 0
scoreboard players set @s kitpvp.soul_carson_left 0
tag @s remove kitpvp.soul_carson_active
scoreboard players set @s kitpvp.soul_halley_timer 0
tag @s remove kitpvp.soul_halley_active
scoreboard players set @s kitpvp.soul_cizhi_timer 0
tag @s remove kitpvp.soul_cizhi_active
scoreboard players set @s kitpvp.soul_bomb_timer 0
tag @s remove kitpvp.soul_bomb_active
scoreboard players set @s kitpvp.bomb_small_cd 0
scoreboard players set @s kitpvp.bomb_big_cd 0
scoreboard players set @s kitpvp.bomb_fake_cd 0
scoreboard players set @s kitpvp.bomb_track_cd 0
scoreboard players set @s kitpvp.bomb_nuke_cd 0
scoreboard players add @s kitpvp.btid 0
scoreboard players set @s kitpvp.turret_heal_cd 0
tag @s remove kitpvp.soul_bow_held
tag @s remove kitpvp.soul_pirate_held
# 僵尸魂石的 +20 生命上限是修饰符，不清掉会跟着带到别的职业 / 下一局（不存在时该命令静默失败）
tag @s remove kitpvp.soul_zombie_active
attribute @s minecraft:generic.max_health modifier remove 00000000-0000-0000-0000-000000000014
tag @s remove kitpvp.soul_fisher_active
tag @s remove kitpvp.arrow_user
tag @s remove kitpvp.soul_ghost_active
tag @s remove kitpvp.soul_venus_owner
tag @s remove kitpvp.sun_hit
scoreboard players set @s kitpvp.sun_hit_timer 0
scoreboard players set @s kitpvp.sun_hit_next 0
# 蓄力火箭跳：tag 是"能不能蓄力"的总开关（里·史莱姆与史莱姆魂石共用），换职业必须摘掉
tag @s remove kitpvp.rocket_jump
tag @s remove kitpvp.rocket_full
tag @s remove kitpvp.rocket_air
tag @s remove kitpvp.soul_slime_active
scoreboard players set @s kitpvp.rocket_charge 0
scoreboard players set @s kitpvp.tep_cd 0
scoreboard players set @s kitpvp.tep_cd_s 0
tag @s remove kitpvp.soul_ep_active
tag @s remove kitpvp.tep_locked
scoreboard players set @s kitpvp.tep_ready 0
scoreboard players set @s kitpvp.soul_slime_timer 0
scoreboard players set @s kitpvp.soul_ghost_timer 0
scoreboard players set @s kitpvp.ghost_minion_cd 0
scoreboard players set @s kitpvp.fisher_no_tri 0
scoreboard players set @s kitpvp.ender_ammo 0
scoreboard players set @s kitpvp.arsonist_ammo 0
scoreboard players set @s kitpvp.werewolf_hit_cd 0
scoreboard players set @s kitpvp.tainted_fisher_cang_timer 0
scoreboard players set @s kitpvp.tainted_fisher_domain_timer 0
scoreboard players set @s kitpvp.sun_flare_timer 0
scoreboard players set @s kitpvp.sun_reload 0
scoreboard players set @s kitpvp.li_reload 0
# ctid 用补零保留：重载后队还在，编号必须和玩家所在队一致（同 etid / vtid）
scoreboard players add @s kitpvp.ctid 0
scoreboard players set @s kitpvp.pa_type 0
scoreboard players set @s kitpvp.pa_type_prev 0
scoreboard players set @s kitpvp.pa_drink_type 0
scoreboard players set @s kitpvp.pa_drink_type_prev 0
scoreboard players set @s kitpvp.coldness 0
scoreboard players set @s kitpvp.venus_cd3 0
scoreboard players set @s kitpvp.venus_dog_timer 0
scoreboard players set @s kitpvp.civil_demon_timer 0


# 水星常驻的 +0.2 移速是玩家身上的属性修饰符，不摘掉会跟着带到别的职业（不存在时该命令静默失败）
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-000000000066
# Notch 模式的 +10 攻击（不存在时静默失败）
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-000000000077

execute unless entity @s[tag=kitpvp.in_pve] run function kitpvp:pve/bonus_clear
attribute @s minecraft:generic.max_health base set 20
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-000000007801
attribute @s minecraft:generic.movement_speed base set 0.1
attribute @s minecraft:generic.attack_damage base set 1
attribute @s minecraft:generic.attack_speed base set 4
attribute @s minecraft:generic.knockback_resistance base set 0
attribute @s minecraft:generic.armor base set 0
attribute @s minecraft:generic.armor_toughness base set 0

# 1.20.1 无 /heal
effect give @s minecraft:instant_health 1 5 true
# 火星魂石的歌与歌词都是逐玩家的播放链：清场时必须替这名玩家停掉，否则会一直放下去
execute if entity @s[tag=kitpvp.soul_mars_active] run function kitpvp:skill/soul/mars_expire
tag @s remove kitpvp.soul_mars_active
scoreboard players set @s kitpvp.soul_mars_timer 0
scoreboard players set @s kitpvp.mars_curse 0
scoreboard players set @s kitpvp.burger_charge 0
scoreboard players set @s kitpvp.burger_snd 20
scoreboard players set @s kitpvp.burger_announced 0
tag @s remove kitpvp.cz_buff
scoreboard players set @s kitpvp.cizhi_timer 0
function kitpvp:skill/zhuzhiwu/cizhi_remove
clear @s minecraft:tripwire_hook{KitTrap:1b}
clear @s minecraft:quartz{KitTrap:1b}
clear @s minecraft:firework_star{KitTrap:1b}
clear @s minecraft:spider_eye{KitTrap:1b}
clear @s minecraft:poppy{KitTrap:1b}
scoreboard players set @s kitpvp.trap_id 0
scoreboard players set @s kitpvp.trap_team 0
scoreboard players set @s kitpvp.trap_hook_cd 0
scoreboard players set @s kitpvp.trap_worm_cd 0

# ===== 附魔师 / 里·附魔师 的清理（移植）=====
function kitpvp:skill/tainted_enchanter/cleanup_one
function kitpvp:skill/book15/clear
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c1
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c2
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c3
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c4
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c5
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c6
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c7
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c8
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c9
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000ca
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000cb
attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000cc
scoreboard players set @s kitpvp.ench_aspd 0
tag @s remove kitpvp.fx_owner
tag @s remove kitpvp.tank_tok

# 混沌战士·《神学大全》（kit 45）：待结算标记 + 主手属性修饰符
tag @s remove kitpvp.tome_armed
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000c701
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-00000000c702
scoreboard players reset @s kitpvp.bow_back
scoreboard players reset @s kitpvp.gun_back

# PVE 回大厅、PVP 重置、直接换职业都要清掉的职业状态。
scoreboard players set @s kitpvp.waitSoul 0
scoreboard players set @s kitpvp.souls 0
scoreboard players set @s kitpvp.boost 0
scoreboard players set @s kitpvp.pp_use 0
scoreboard players set @s kitpvp.ft_use 0
scoreboard players set @s kitpvp.ft_power 0
scoreboard players set @s kitpvp.stance 0
scoreboard players set @s kitpvp.fist 0
scoreboard players set @s kitpvp.growth 0
scoreboard players set @s kitpvp.blows 0
scoreboard players set @s kitpvp.fistBank 0
scoreboard players set @s kitpvp.empowered 0
scoreboard players set @s kitpvp.momentum 0
scoreboard players set @s kitpvp.wolves 0
scoreboard players set @s kitpvp.ot_use 0
scoreboard players set @s kitpvp.ot_hit 0
scoreboard players set @s kitpvp.ot_hurt 0
scoreboard players set @s kitpvp.ot_kill 0
scoreboard players set @s kitpvp.np_cd 0
scoreboard players set @s kitpvp.np_hit 0
scoreboard players set @s kitpvp.np_wave 0
scoreboard players set @s kitpvp.np_need 0
scoreboard players set @s kitpvp.np_time 0
scoreboard players set @s kitpvp.np_egg 0
scoreboard players set @s kitpvp.ur_snow 0
scoreboard players set @s kitpvp.ur_bee 0
