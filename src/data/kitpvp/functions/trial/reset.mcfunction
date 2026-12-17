# 重放当前玩家所在场地的模板（把试炼中炸掉 / 拆掉的部分恢复）
scoreboard players operation #trial kitpvp.game = @s kitpvp.trial
function kitpvp:trial/place
function kitpvp:trial/spawn
tellraw @s [{"text":"[试炼] ","color":"light_purple","bold":true},{"text":"已重放场景","color":"gray"}]
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.6 1.4
