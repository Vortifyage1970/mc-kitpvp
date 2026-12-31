execute if score #state kitpvp.game matches 1 if score #global kitpvp.map matches 11 run function kitpvp:map/toronto/cart_buttons

# 陷阱师：捡到别人陷阱的兜底扫描（对所有参战玩家，每 4 刻一次）
execute as @a[tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/zhanshishi/scan_fallback
execute as @a[gamemode=survival,tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.kit=66,kitpvp.alive=1}] if predicate kitpvp:mercury_trail at @s run particle minecraft:dust 0.80 0.90 1 0.7 ~ ~0.12 ~ 0.14 0.04 0.14 0 1 normal @s
# 末影珍珠、传送门或高速移动越过整个外壳时兜底，不限制旁观者。
execute if score #pve kitpvp.game matches 1.. as @a[tag=kitpvp.pve_fighting,tag=!kitpvp.downed,gamemode=survival] in minecraft:overworld unless entity @s[x=992,y=47,z=992,dx=23,dy=11,dz=17] run tp @s 995.5 50 994.5
