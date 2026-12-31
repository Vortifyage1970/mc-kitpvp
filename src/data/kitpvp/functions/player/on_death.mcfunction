scoreboard players set @s kitpvp.frost 0
tag @s remove kitpvp.frozen
scoreboard players set @s kitpvp.thaw 0
# 死亡入口。大厅 / 试炼场地内死亡不计（判据 tag=kitpvp.in_lobby / kitpvp.in_trial）：不计数、不扣命、不淘汰
execute unless entity @s[tag=kitpvp.in_lobby] unless entity @s[tag=kitpvp.in_trial] unless entity @s[tag=kitpvp.in_pve] run scoreboard players add @s kitpvp.deaths 1

execute unless entity @s[tag=kitpvp.in_lobby] unless entity @s[tag=kitpvp.in_pve] run tag @s add kitpvp.respawn_pending

execute unless entity @s[tag=kitpvp.in_lobby] unless entity @s[tag=kitpvp.in_trial] unless entity @s[tag=kitpvp.in_pve] unless entity @s[tag=kitpvp.death_immune] run scoreboard players remove @s kitpvp.lives 1
# 本局死亡数（毫发无损成就用）
execute if score #state kitpvp.game matches 1 unless entity @s[tag=kitpvp.in_lobby] unless entity @s[tag=kitpvp.in_trial] unless entity @s[tag=kitpvp.in_pve] run scoreboard players add @s kitpvp.round_deaths 1
# 以牙还牙：4 格内有存活的地球 / 里·坦克（带荆棘）→ 记为反伤击杀
execute if score #state kitpvp.game matches 1 unless entity @s[tag=kitpvp.in_pve] at @s run function kitpvp:profile/thorns
# 个性化：只在真正的对局里、真正扣命时上报（大厅 / 试炼 / PVE / 无敌期都不算；傀儡替身不扣命也就不触发）
execute if score #state kitpvp.game matches 1 unless entity @s[tag=kitpvp.in_lobby] unless entity @s[tag=kitpvp.in_trial] unless entity @s[tag=kitpvp.in_pve] unless entity @s[tag=kitpvp.death_immune] run advancement grant @s only kitpvp:profile/life

# alive=1 守卫：防止旁观者被 /kill 时重复淘汰
execute unless entity @s[tag=kitpvp.in_lobby] unless entity @s[tag=kitpvp.in_trial] unless entity @s[tag=kitpvp.in_pve] if score @s kitpvp.lives matches ..0 if score @s kitpvp.alive matches 1 run function kitpvp:player/eliminate

execute if entity @s[tag=kitpvp.in_lobby] run function kitpvp:lobby/enter

# PVE：死亡 = 出局观战
execute if entity @s[tag=kitpvp.in_pve] run function kitpvp:pve/on_death
