# 名叫「海龟蛋」的实体（load 里按装饰保护的那批）每局复原前统一清掉
kill @e[name="海龟蛋"]
kill @e[tag=kitpvp.tamer_wolf]
# 按类型清狼时给装饰留口：手摆的狼打了 kitpvp.displayitem 就不会被这条误杀（见 04 §七.3）
kill @e[type=wolf,tag=!kitpvp.displayitem]

execute if score #global kitpvp.map matches 1 run function kitpvp:map/desert/restore
execute if score #global kitpvp.map matches 2 run function kitpvp:map/arena/restore
execute if score #global kitpvp.map matches 3 run function kitpvp:map/snow/restore
execute if score #global kitpvp.map matches 7 run function kitpvp:map/earth/restore
execute if score #global kitpvp.map matches 8 run function kitpvp:map/xian/restore
execute if score #global kitpvp.map matches 9 run function kitpvp:map/mansion/restore
execute if score #global kitpvp.map matches 10 run function kitpvp:map/cobblestone/restore
execute if score #global kitpvp.map matches 11 run function kitpvp:map/toronto/restore
execute if score #global kitpvp.map matches 12 run function kitpvp:map/ocean/restore
execute if score #global kitpvp.map matches 13 run function kitpvp:map/mineshaft/restore
execute if score #global kitpvp.map matches 14 run function kitpvp:map/duality/restore

# 容器和实体被替换后才可能产生新掉落。随机图随后归零，补扫不能再读大厅当前选图。
scoreboard players operation #restored_map kitpvp.game = #global kitpvp.map
function kitpvp:map/clear_drops
execute if score #restored_map kitpvp.game matches 1.. run schedule function kitpvp:map/after_restore 2t replace
