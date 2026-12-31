# 线性档位：amplifier = floor(charge × 3 / 8)，40 刻正好到 XV（等级 XVI）。跳跃提升只有一个效果槽，每刻按档位重挂 4 秒
execute if score @s kitpvp.rocket_charge matches 0..2 run effect give @s minecraft:jump_boost 4 0 true
execute if score @s kitpvp.rocket_charge matches 3..5 run effect give @s minecraft:jump_boost 4 1 true
execute if score @s kitpvp.rocket_charge matches 6..7 run effect give @s minecraft:jump_boost 4 2 true
execute if score @s kitpvp.rocket_charge matches 8..10 run effect give @s minecraft:jump_boost 4 3 true
execute if score @s kitpvp.rocket_charge matches 11..13 run effect give @s minecraft:jump_boost 4 4 true
execute if score @s kitpvp.rocket_charge matches 14..16 run effect give @s minecraft:jump_boost 4 5 true
execute if score @s kitpvp.rocket_charge matches 17..18 run effect give @s minecraft:jump_boost 4 6 true
execute if score @s kitpvp.rocket_charge matches 19..21 run effect give @s minecraft:jump_boost 4 7 true
execute if score @s kitpvp.rocket_charge matches 22..24 run effect give @s minecraft:jump_boost 4 8 true
execute if score @s kitpvp.rocket_charge matches 25..26 run effect give @s minecraft:jump_boost 4 9 true
execute if score @s kitpvp.rocket_charge matches 27..29 run effect give @s minecraft:jump_boost 4 10 true
execute if score @s kitpvp.rocket_charge matches 30..32 run effect give @s minecraft:jump_boost 4 11 true
execute if score @s kitpvp.rocket_charge matches 33..34 run effect give @s minecraft:jump_boost 4 12 true
execute if score @s kitpvp.rocket_charge matches 35..37 run effect give @s minecraft:jump_boost 4 13 true
execute if score @s kitpvp.rocket_charge matches 38..39 run effect give @s minecraft:jump_boost 4 14 true
execute if score @s kitpvp.rocket_charge matches 40..40 run effect give @s minecraft:jump_boost 4 15 true

# 蓄力音效：每 10 刻一声、音高往上走，音量加大；满蓄力再响一声（charge 停在 40，用 rocket_full 保证只响一次）
execute if score @s kitpvp.rocket_charge matches 10 run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.8 1.3
execute if score @s kitpvp.rocket_charge matches 20 run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.6
execute if score @s kitpvp.rocket_charge matches 30 run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 1.0 2.0
execute if score @s kitpvp.rocket_charge matches 40 unless entity @s[tag=kitpvp.rocket_full] run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1.0 1.2
execute if score @s kitpvp.rocket_charge matches 40 unless entity @s[tag=kitpvp.rocket_full] run particle minecraft:item_slime ~ ~0.22 ~ 0.36 0.32 0.36 0.05 13 normal
execute if score @s kitpvp.rocket_charge matches 40 unless entity @s[tag=kitpvp.rocket_full] run particle minecraft:dust 0.38 1 0.08 1.6 ~ ~0.3 ~ 0.36 0.32 0.36 0.05 10 normal
execute if score @s kitpvp.rocket_charge matches 40 run tag @s add kitpvp.rocket_full
