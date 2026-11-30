# 在前 9 格（hotbar 0..8）里找带 KitEnch 的金剑，拷到临时盔甲架头上
# 说明：/data 不能改玩家背包（Unable to modify player data），只能用 item replace 绕
scoreboard players set #sw_slot kitpvp.game -1
kill @e[tag=kitpvp.ench_bench]
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["kitpvp.ench_bench"],Invisible:1b,NoGravity:1b,Invulnerable:1b}
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.0
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 0
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.1
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 1
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.2
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 2
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.3
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 3
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.4
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 4
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.5
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 5
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.6
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 6
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.7
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 7
execute if score #sw_slot kitpvp.game matches -1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s hotbar.8
execute if score #sw_slot kitpvp.game matches -1 if data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.KitEnch run scoreboard players set #sw_slot kitpvp.game 8
