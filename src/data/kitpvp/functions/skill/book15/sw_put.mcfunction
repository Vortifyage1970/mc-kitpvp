# 把台面上改好的金剑放回它原来的格子，然后清掉台子（item replace 会顺带同步客户端）
execute if score #sw_slot kitpvp.game matches 0 run item replace entity @s hotbar.0 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 1 run item replace entity @s hotbar.1 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 2 run item replace entity @s hotbar.2 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 3 run item replace entity @s hotbar.3 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 4 run item replace entity @s hotbar.4 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 5 run item replace entity @s hotbar.5 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 6 run item replace entity @s hotbar.6 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 7 run item replace entity @s hotbar.7 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #sw_slot kitpvp.game matches 8 run item replace entity @s hotbar.8 from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
kill @e[tag=kitpvp.ench_bench]
