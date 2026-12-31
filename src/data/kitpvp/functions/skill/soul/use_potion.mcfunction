execute at @s run function kitpvp:fx/soul
# 药剂师魂石：从 表/里/混沌 三位药剂师的药水池里随机抽 2 瓶（每次独立抽，可重复），20 秒后从背包消失
# 首行无条件推进快照（铁律），漏写会每刻重复发
scoreboard players operation @s kitpvp.soul_potion_last = @s kitpvp.soul_potion_used

# 清掉载体（河豚蛋刷出的那只，只认专属 tag，不碰野生的）
execute at @s run kill @e[type=minecraft:pufferfish,tag=kitpvp.soul_potion_token,distance=..16,sort=nearest,limit=1]

# 抽两次（potion_roll 里 8 位随机 → 0..255 对 20 取模 → 0..19 分支 give）
function kitpvp:skill/soul/potion_roll
function kitpvp:skill/soul/potion_roll

scoreboard players set @s kitpvp.soul_potion_timer 400
tag @s add kitpvp.soul_potion_active

title @s actionbar {"text":"魂石·药剂：随机 2 瓶药水（20 秒后消失）","color":"aqua"}
playsound minecraft:entity.lingering_potion.throw master @s ~ ~ ~ 0.8 1.2
