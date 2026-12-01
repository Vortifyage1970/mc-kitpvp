# 附魔师（15，book15 体系）/ 里·附魔师（99，原 ench 体系）的每刻车道
execute if entity @a[scores={kitpvp.kit=15}] run function kitpvp:skill/book15/hud
execute if entity @a[scores={kitpvp.kit=99}] run function kitpvp:skill/tainted_enchanter/hud

# 表·附魔师：书被动（含属性/计时/升级）；只有局内生效（passive 内部判 #state）
execute as @a[tag=kitpvp.selected,scores={kitpvp.kit=15,kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/book15/passive

# 里·附魔师：抽卡与领域（原样）
execute if score #state kitpvp.game matches 1 as @a[tag=kitpvp.selected,scores={kitpvp.kit=99,kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/tainted_enchanter/player_tick
