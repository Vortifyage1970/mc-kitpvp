execute unless entity @s[tag=kitpvp.in_lobby,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_trial,tag=!kitpvp.in_pve,gamemode=adventure,scores={kitpvp.kit=1..,kitpvp.alive=1}] run tellraw @s {"text":"请先在主大厅选择职业。","color":"yellow"}
execute if score #pve kitpvp.game matches 0 unless score #arena_load kitpvp.game matches 1.. if entity @s[tag=kitpvp.in_lobby,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_trial,tag=!kitpvp.in_pve,gamemode=adventure,scores={kitpvp.kit=1..,kitpvp.alive=1}] run function kitpvp:pve/enlist
function kitpvp:pve/menu
