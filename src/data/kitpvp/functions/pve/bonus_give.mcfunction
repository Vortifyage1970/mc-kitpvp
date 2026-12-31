tag @s add kitpvp.bonus_used
give @s minecraft:shield{KitArenaBonus:1b,Unbreakable:1b,display:{Name:'{"text":"挑战者之盾","italic":false,"color":"gold"}'}} 1
execute if score #bonus_count kitpvp.game matches 1 run attribute @s minecraft:generic.max_health modifier add 7f1141ea-819a-4c3b-983b-645eb6d60749 "kitpvp.arena_bonus" 20 add
execute if score #bonus_count kitpvp.game matches 1 run give @s minecraft:enchanted_golden_apple{KitArenaBonus:1b} 5
execute if score #bonus_count kitpvp.game matches 2 run give @s minecraft:enchanted_golden_apple{KitArenaBonus:1b} 1
tellraw @s {"text":"人数加成已生效。本局无法解锁「非人类」。","color":"gold"}
