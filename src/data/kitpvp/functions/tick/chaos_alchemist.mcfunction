# ===== 混沌药剂师（kit 36）=====
tag @a remove kitpvp.hold_ca_prev
tag @a[tag=kitpvp.hold_ca] add kitpvp.hold_ca_prev
tag @a[scores={kitpvp.kit=36}] remove kitpvp.hold_ca
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosPotion run tag @s add kitpvp.hold_ca
execute as @a[scores={kitpvp.kit=36}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosPotion:1b}}] run tag @s add kitpvp.hold_ca
execute as @a[scores={kitpvp.kit=36}] run scoreboard players operation @s kitpvp.ca_type_prev = @s kitpvp.ca_type
scoreboard players set @a[scores={kitpvp.kit=36}] kitpvp.ca_type 0
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosIpecac run scoreboard players set @s kitpvp.ca_type 1
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosRelaxant run scoreboard players set @s kitpvp.ca_type 2
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosAdrenaline run scoreboard players set @s kitpvp.ca_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosIpecac:1b}}] run scoreboard players set @s kitpvp.ca_type 1
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosRelaxant:1b}}] run scoreboard players set @s kitpvp.ca_type 2
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosAdrenaline:1b}}] run scoreboard players set @s kitpvp.ca_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.cal_used > @s kitpvp.cal_last run function kitpvp:skill/chaos_alchemist/cast

tag @a remove kitpvp.hold_ca_drink_prev
tag @a[tag=kitpvp.hold_ca_drink] add kitpvp.hold_ca_drink_prev
tag @a[scores={kitpvp.kit=36}] remove kitpvp.hold_ca_drink
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosElixir run tag @s add kitpvp.hold_ca_drink
execute as @a[scores={kitpvp.kit=36}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosElixir:1b}}] run tag @s add kitpvp.hold_ca_drink
execute as @a[scores={kitpvp.kit=36}] run scoreboard players operation @s kitpvp.ca_elixir_type_prev = @s kitpvp.ca_elixir_type
scoreboard players set @a[scores={kitpvp.kit=36}] kitpvp.ca_elixir_type 0
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosAmphetamine run scoreboard players set @s kitpvp.ca_elixir_type 1
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosAnodyne run scoreboard players set @s kitpvp.ca_elixir_type 2
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosSomatropin run scoreboard players set @s kitpvp.ca_elixir_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosAmphetamine:1b}}] run scoreboard players set @s kitpvp.ca_elixir_type 1
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosAnodyne:1b}}] run scoreboard players set @s kitpvp.ca_elixir_type 2
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosSomatropin:1b}}] run scoreboard players set @s kitpvp.ca_elixir_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.cal_elixir_used > @s kitpvp.cal_elixir_last run function kitpvp:skill/chaos_alchemist/elixir_cast
