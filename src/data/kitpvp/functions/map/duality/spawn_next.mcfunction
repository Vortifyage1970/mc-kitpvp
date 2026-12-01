# 按游标 #cur 领一个出生点（兜底用；spawn_N 内部会 +1 并回绕）
execute if score #cur kitpvp.tmp matches 1 run function kitpvp:map/duality/spawn_1
execute if score #cur kitpvp.tmp matches 2 run function kitpvp:map/duality/spawn_2
execute if score #cur kitpvp.tmp matches 3 run function kitpvp:map/duality/spawn_3
execute if score #cur kitpvp.tmp matches 4 run function kitpvp:map/duality/spawn_4
execute if score #cur kitpvp.tmp matches 5 run function kitpvp:map/duality/spawn_5
execute if score #cur kitpvp.tmp matches 6 run function kitpvp:map/duality/spawn_6
execute if score #cur kitpvp.tmp matches 7 run function kitpvp:map/duality/spawn_7
