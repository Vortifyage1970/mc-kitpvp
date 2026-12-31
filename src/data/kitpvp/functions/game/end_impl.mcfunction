tag @a[tag=kitpvp.titled] remove kitpvp.titled
execute as @a[tag=!kitpvp.in_pve,tag=kitpvp.preview] run function kitpvp:music/preview/stop
# 结算入口：锁状态 → 宣布胜者（或平局/管理员终止）→ 10 秒后 reset。..0 与 2.. 两个分支只供手动调用 end 时使用；自动路径恒为 matches 1。
scoreboard players set #state kitpvp.game 2
# 个性化成就：先上报本局结果（必须在 profile/end 之前）
execute as @a[tag=kitpvp.selected,tag=!kitpvp.in_pve,tag=!kitpvp.spectator] run advancement grant @s only kitpvp:profile/ev/match_played
execute if score #survivors kitpvp.game matches 1 as @a[tag=kitpvp.selected,tag=!kitpvp.in_pve,tag=!kitpvp.spectator,gamemode=!spectator] run function kitpvp:profile/win
# 个性化：结算收尾这一局
advancement grant @a[tag=kitpvp.selected,tag=!kitpvp.in_pve] only kitpvp:profile/end
# 结算刚开始就清驯兽师狼，避免 10 秒结算期间主人离开后狼随区块卸载而漏过 reset
kill @e[tag=kitpvp.tamer_wolf,predicate=!kitpvp:active_arena]

# iLsacuL 专用清除：此刻玩家全在图里、区块是加载的，猪抓得到（见 04 §十四）
function kitpvp:game/li_purge

# 结算音乐与天光：先停掉雨爱（它是一条 schedule 链，不主动停会一直播到下局），；再把昼夜循环交还给原版——各图要定格的话在 game/start_impl 里自己关
function kitpvp:music/yu_ai/stop
# 顺手清掉上局可能还挂着的 winning 音乐盒（tag/分数），避免叠加
execute as @a[tag=!kitpvp.in_pve] run function kitpvp:music/winning/stop
gamerule doDaylightCycle true

execute if score #survivors kitpvp.game matches 1 run title @a[tag=!kitpvp.in_pve] times 10 60 20
execute if score #survivors kitpvp.game matches 1 run title @a[tag=!kitpvp.in_pve] title {"text":"游戏结束","color":"gold","bold":true}
execute if score #survivors kitpvp.game matches 1 run title @a[tag=!kitpvp.in_pve] subtitle [{"text":"胜者：","color":"yellow"},{"selector":"@a[tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.spectator]","color":"white","bold":true}]
execute if score #survivors kitpvp.game matches 1 unless entity @a[tag=kitpvp.selected,tag=!kitpvp.in_pve,tag=!kitpvp.spectator,tag=kitpvp.titled] run tellraw @a[tag=!kitpvp.in_pve] [{"text":"[胜利]","color":"gold","bold":true},{"selector":"@a[tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.spectator]","color":"yellow"},{"text":" 赢了！","color":"yellow"}]
tag @a[tag=kitpvp.titled] remove kitpvp.titled
execute if score #survivors kitpvp.game matches 1 as @a[tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.spectator] run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1

execute if score #debug kitpvp.game matches 1 if score #survivors kitpvp.game matches 1 as @a[tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.spectator,limit=1] if entity @s[tag=kitpvp.custom_test] run scoreboard players add @s kitpvp.pvp_wins 1
execute if score #survivors kitpvp.game matches 1 as @a[tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.spectator,limit=1] run function kitpvp:music/box/winner

execute if score #survivors kitpvp.game matches ..0 run tellraw @a[tag=!kitpvp.in_pve] [{"text":"[平局]","color":"gray","bold":true},{"text":"本局无幸存者","color":"gray"}]
execute if score #survivors kitpvp.game matches 2.. run tellraw @a[tag=!kitpvp.in_pve] [{"text":"[结束]","color":"red","bold":true},{"text":"本局被管理员终止","color":"gray"}]

# 结算期封锁：10 秒内给全体抗性 V（100% 减伤），避免结算期间还有人被打死
effect give @a[tag=!kitpvp.in_pve] minecraft:resistance 10 4 true

# 200 刻 = 10 秒；replace 保证重复调用不叠定时器
schedule function kitpvp:game/finish_reset 200t replace
