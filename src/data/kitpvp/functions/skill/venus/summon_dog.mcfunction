# 在 @s（金星玩家）脚下生成舔狗，并补上主人 UUID 与归属编号；狼是否"已驯服"只取决于 Owner 是否为空：set from entity @s UUID 就是自动驯服

# 幂等闸门：同号只允许一只。复活计时误判、重选职业的竞态都会走到这里，先清掉可见的残留再生成
function kitpvp:skill/venus/despawn

execute at @s run function kitpvp:summon/venus_dog
execute as @s run data modify entity @e[type=minecraft:wolf,tag=kitpvp.venus_dog_new,sort=nearest,limit=1] Owner set from entity @s UUID
execute as @s run scoreboard players operation @e[type=minecraft:wolf,tag=kitpvp.venus_dog_new,sort=nearest,limit=1] kitpvp.dog_owner = @s kitpvp.vtid

execute if entity @s[type=player] run function kitpvp:util/read_owner
execute if entity @s[type=player] as @e[tag=kitpvp.venus_dog_new,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob] run function kitpvp:util/bind_owner
tag @e[type=minecraft:wolf,tag=kitpvp.venus_dog_new] remove kitpvp.venus_dog_new
