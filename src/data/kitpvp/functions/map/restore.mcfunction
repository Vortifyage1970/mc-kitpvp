# 名叫「海龟蛋」的实体（load 里按装饰保护的那批）每局复原前统一清掉
kill @e[name="海龟蛋",predicate=!kitpvp:active_arena]
kill @e[tag=kitpvp.tamer_wolf,predicate=!kitpvp:active_arena]
# 按类型清狼时给装饰留口：手摆的狼打了 kitpvp.displayitem 就不会被这条误杀（见 04 §七.3）
kill @e[type=wolf,tag=!kitpvp.displayitem,predicate=!kitpvp:active_arena]

function kitpvp:map/dispatch_restore

# 容器和实体被替换后才可能产生新掉落。随机图随后归零，补扫不能再读大厅当前选图。
scoreboard players operation #restored_map kitpvp.game = #global kitpvp.map
function kitpvp:map/clear_drops
execute if score #restored_map kitpvp.game matches 1.. run schedule function kitpvp:map/after_restore 2t replace
