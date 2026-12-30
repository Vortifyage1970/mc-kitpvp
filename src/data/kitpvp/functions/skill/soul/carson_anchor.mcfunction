tag @s remove kitpvp.soul_carson_new
function kitpvp:util/bind_owner
scoreboard players operation @s kitpvp.soul_earth_team = #steam kitpvp.game
execute if score #steam kitpvp.game matches 0 run scoreboard players operation @s kitpvp.ctid = #caster kitpvp.ctid
scoreboard players set @s kitpvp.soul_carson_left 5
scoreboard players set @s kitpvp.soul_carson_timer 20
