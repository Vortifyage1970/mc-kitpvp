# ===== 里·药剂师（kit 35）=====
tag @a remove kitpvp.hold_ta_prev
tag @a[tag=kitpvp.hold_ta] add kitpvp.hold_ta_prev
tag @a[scores={kitpvp.kit=35}] remove kitpvp.hold_ta
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedPotion run tag @s add kitpvp.hold_ta
execute as @a[scores={kitpvp.kit=35}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedPotion:1b}}] run tag @s add kitpvp.hold_ta
execute as @a[scores={kitpvp.kit=35}] run scoreboard players operation @s kitpvp.ta_type_prev = @s kitpvp.ta_type
scoreboard players set @a[scores={kitpvp.kit=35}] kitpvp.ta_type 0
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedWeak run scoreboard players set @s kitpvp.ta_type 1
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedSlow run scoreboard players set @s kitpvp.ta_type 2
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedHurt run scoreboard players set @s kitpvp.ta_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedWeak:1b}}] run scoreboard players set @s kitpvp.ta_type 1
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedSlow:1b}}] run scoreboard players set @s kitpvp.ta_type 2
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedHurt:1b}}] run scoreboard players set @s kitpvp.ta_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.tal_used > @s kitpvp.tal_last run function kitpvp:skill/tainted_alchemist/cast

tag @a remove kitpvp.hold_ta_drink_prev
tag @a[tag=kitpvp.hold_ta_drink] add kitpvp.hold_ta_drink_prev
tag @a[scores={kitpvp.kit=35}] remove kitpvp.hold_ta_drink
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedElixir run tag @s add kitpvp.hold_ta_drink
execute as @a[scores={kitpvp.kit=35}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedElixir:1b}}] run tag @s add kitpvp.hold_ta_drink
execute as @a[scores={kitpvp.kit=35}] run scoreboard players operation @s kitpvp.ta_elixir_type_prev = @s kitpvp.ta_elixir_type
scoreboard players set @a[scores={kitpvp.kit=35}] kitpvp.ta_elixir_type 0
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedPoison run scoreboard players set @s kitpvp.ta_elixir_type 1
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedWither run scoreboard players set @s kitpvp.ta_elixir_type 2
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedJump run scoreboard players set @s kitpvp.ta_elixir_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedPoison:1b}}] run scoreboard players set @s kitpvp.ta_elixir_type 1
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedWither:1b}}] run scoreboard players set @s kitpvp.ta_elixir_type 2
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedJump:1b}}] run scoreboard players set @s kitpvp.ta_elixir_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.tal_elixir_used > @s kitpvp.tal_elixir_last run function kitpvp:skill/tainted_alchemist/elixir_cast
