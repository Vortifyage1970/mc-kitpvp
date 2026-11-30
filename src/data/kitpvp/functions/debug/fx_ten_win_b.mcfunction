# 爆奖 B：动物彩蛋 + 闪光
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.parrot.imitate.ghast master @s ~ ~ ~ 0.7 1.2 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.goat.ambient master @s ~ ~ ~ 0.7 0.95 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.7 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:flash ~ ~1 ~ 0.1 0.1 0.1 0.1 3 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 1.4 1.4 1.4 0.8 30 force
