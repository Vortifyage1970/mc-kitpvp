# 窗口末尾补一只（有剩余才补），随即扣减剩余
execute if score @s kitpvp.soul_carson_left matches 1.. run function kitpvp:skill/soul/carson_summon_once
execute if score @s kitpvp.soul_carson_left matches 1.. run scoreboard players remove @s kitpvp.soul_carson_left 1
