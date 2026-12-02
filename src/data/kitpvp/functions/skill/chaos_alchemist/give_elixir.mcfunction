scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitChaosAmphetamine:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/chaos_alchemist/give_elixir_amphetamine
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitChaosAnodyne:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/chaos_alchemist/give_elixir_anodyne
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitChaosSomatropin:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/chaos_alchemist/give_elixir_somatropin
