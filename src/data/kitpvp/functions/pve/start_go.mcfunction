function kitpvp:pve/clear_shells
# 真正开局：把队列里的人送进竞技场
scoreboard players set #pve kitpvp.game 2
scoreboard players set #arena_hackers kitpvp.game 0
scoreboard players set #arena_pig kitpvp.game 0
scoreboard players set #arena_apoc kitpvp.game 0
scoreboard players set #pve_wave kitpvp.game 0
scoreboard players set #pve_timer kitpvp.game 100
scoreboard players set #pve_left kitpvp.game 0
scoreboard players set #pve_total kitpvp.game 0
scoreboard players set #pve_spot kitpvp.game 0
scoreboard players set #pve_top kitpvp.game 0

# 进场：保留背包（他们在大厅选好的职业装备），摘掉大厅状态
# 入场会逐人移除排队标记，先快照最终人数。
execute store result score #bonus_count kitpvp.game if entity @a[tag=kitpvp.pve_queued]
execute as @a[tag=kitpvp.pve_queued] run function kitpvp:pve/enter_one

tag @a[tag=kitpvp.in_pve] remove kitpvp.retry_solo
execute if score #pve_top kitpvp.game matches 1 run tag @a[tag=kitpvp.in_pve] add kitpvp.retry_solo
# 广播 + HUD
tellraw @a [{"text":"[尸潮] ","color":"red","bold":true},{"text":"竞技场大门关闭。","color":"gray"}]
bossbar set kitpvp:pve players @a[tag=kitpvp.in_pve]
bossbar set kitpvp:pve visible true
bossbar set kitpvp:pve color red
bossbar set kitpvp:pve max 8
bossbar set kitpvp:pve value 0
bossbar set kitpvp:pve name {"text":"准备中…","color":"yellow"}
playsound minecraft:entity.wither.spawn master @a ~ ~ ~ 0.7 1.2
