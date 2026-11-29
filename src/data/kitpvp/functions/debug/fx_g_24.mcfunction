# 过载演出 FX_G 第 24/24 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.88 0.88 0.88 0.15 14 force
execute as @p at @s run title @s actionbar {"text":"+=#*=▒%","color":"green"}
execute as @p at @s run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1.0 1.2 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1.0 1.8 1
execute as @p at @s run playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 1.0 1.4 1
execute as @p at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.8 0.8 0.8 0.5 60 force
execute as @p at @s run particle minecraft:flash ~ ~1 ~ 0.1 0.1 0.1 0.1 1 force
execute as @p at @s run summon minecraft:firework_rocket ~ ~1 ~ {Life:0,LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",Count:1b,tag:{Fireworks:{Flight:1b,Explosions:[{Type:1b,Colors:[I;16777215,16711680,65280,255],Trail:1b,Flicker:1b}]}}}}
execute as @p at @s run title @s title {"text":"＼ 开 奖 ／","color":"gold","bold":true}
execute as @p at @s run title @s times 0 14 6
execute as @p at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.4 0.4 0.4 0.1 1 force
