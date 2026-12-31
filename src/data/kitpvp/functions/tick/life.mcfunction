execute as @a[tag=!kitpvp.joined] run function kitpvp:player/join
# 重载或离线错过结算的玩家也必须退场。
execute if score #pve kitpvp.game matches 0 as @a[tag=kitpvp.in_pve] run function kitpvp:pve/exit_one
execute as @a[tag=kitpvp.pve_exit_pending] unless entity @s[nbt={Health:0.0f}] run function kitpvp:pve/return_lobby
execute as @a[tag=kitpvp.pve_watch_pending,tag=kitpvp.in_pve,tag=kitpvp.pve_dead] unless entity @s[nbt={Health:0.0f}] run function kitpvp:pve/spectate

execute as @a[scores={kitpvp.cd=1..}] run scoreboard players remove @s kitpvp.cd 1
execute as @a[scores={kitpvp.cd2=1..}] run scoreboard players remove @s kitpvp.cd2 1
execute as @a[scores={kitpvp.sun_reload=1..}] run scoreboard players remove @s kitpvp.sun_reload 1
execute as @a[scores={kitpvp.li_reload=1..}] run scoreboard players remove @s kitpvp.li_reload 1
# 绝境翻盘：自己只剩 1 命、场上还有对手 3 命以上时打标记
execute as @a[scores={kitpvp.lives=1,kitpvp.alive=1},tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve] if entity @a[tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,scores={kitpvp.alive=1,kitpvp.lives=3..}] run tag @s add kitpvp.comeback
execute as @a[tag=kitpvp.li_reload_cd,tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.kit=98,kitpvp.alive=1,kitpvp.li_reload=..0}] run title @s actionbar {"text":"AWP 换弹已就绪","color":"gold"}
tag @a[tag=kitpvp.li_reload_cd,scores={kitpvp.li_reload=..0}] remove kitpvp.li_reload_cd
execute as @a[scores={kitpvp.venus_cd3=1..}] run scoreboard players remove @s kitpvp.venus_cd3 1
execute as @a[tag=kitpvp.pirate_reload_cd,tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.kit=9,kitpvp.alive=1,kitpvp.cd=..0}] run title @s actionbar {"text":"手炮换弹已就绪","color":"dark_blue"}
tag @a[tag=kitpvp.pirate_reload_cd,scores={kitpvp.cd=..0}] remove kitpvp.pirate_reload_cd
execute if score #pve kitpvp.game matches 1.. as @a[tag=kitpvp.in_pve] unless score @s kitpvp.arena_id = #arena_id kitpvp.game run function kitpvp:pve/exit_one
