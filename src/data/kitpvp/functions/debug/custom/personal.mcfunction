execute if score #debug kitpvp.game matches 1 run tag @s add kitpvp.custom_test
execute if score #debug kitpvp.game matches 1 run tellraw @s [{"text":"个性化","color":"gold","bold":true}]
execute if score #debug kitpvp.game matches 1 run tellraw @s [{"text":"[音乐盒]  ","color":"aqua","clickEvent":{"action":"run_command","value":"/musicbox"}},{"text":"试听或选择获胜时的凯歌","color":"gray"}]
execute if score #debug kitpvp.game matches 1 run tellraw @s [{"text":"[职业皮肤]  ","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/custom/skins"}},{"text":"战士 · 胸甲纹饰","color":"gray"}]
execute if score #debug kitpvp.game matches 1 run tellraw @s [{"text":"[成就]  ","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/custom/achievements"}},{"text":"查看对战胜场","color":"gray"}]
execute if score #debug kitpvp.game matches 1 run tellraw @s [{"text":"[解锁方式]  ","color":"white","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/custom/unlocks"}},{"text":"[逛职业展厅]  ","color":"white","clickEvent":{"action":"run_command","value":"/function kitpvp:lobby/visit/hall"}}]
execute if score #debug kitpvp.game matches 1 run tellraw @s [{"text":"[返回大厅菜单]  ","color":"gray","clickEvent":{"action":"run_command","value":"/function kitpvp:lobby/menu"}}]
