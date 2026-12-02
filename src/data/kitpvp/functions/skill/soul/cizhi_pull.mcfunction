# 1.20.1 拿不到"被击中的实体"：用命中瞬间 4 格内最近的「其他玩家」近似（只认玩家，同 mars/target 的做法）
# 先给自己打标，否则 distance 0 的自己永远是最近的那个
tag @s add kitpvp.soul_cz_self
execute at @s run tag @a[distance=..4,tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator,tag=!kitpvp.soul_cz_self,sort=nearest,limit=1] add kitpvp.soul_cz_target
# 随机一名"既不是自己、也不是目标"的参战玩家，把目标传送过去（场上没有别人就什么都不做）
execute at @r[tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator,tag=!kitpvp.soul_cz_self,tag=!kitpvp.soul_cz_target] run tp @a[tag=kitpvp.soul_cz_target,limit=1] ~ ~ ~
tag @a remove kitpvp.soul_cz_target
tag @s remove kitpvp.soul_cz_self
