execute if score #state kitpvp.game matches 1 if score #global kitpvp.map matches 11 run function kitpvp:map/toronto/cart_buttons

# 陷阱师：捡到别人陷阱的兜底扫描（对所有参战玩家，每 4 刻一次）
execute as @a[tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/zhanshishi/scan_fallback
