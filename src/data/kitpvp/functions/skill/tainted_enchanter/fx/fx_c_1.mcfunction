# 抽卡演出候选 FX_C：第 1 拍
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 0.3 0.1 0.3 0.3 5 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_c_2 2t replace
