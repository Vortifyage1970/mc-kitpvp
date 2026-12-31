advancement revoke @s only kitpvp:puppet_kill
scoreboard players set #killer kitpvp.game -1
execute if entity @s[tag=kitpvp.selected] on attacker if entity @s[tag=kitpvp.puppet] run scoreboard players operation #killer kitpvp.game = @s kitpvp.bond
execute as @a[tag=kitpvp.downed] if score @s kitpvp.bond = #killer kitpvp.game run advancement grant @s only kitpvp:profile/ev/puppet_kill
execute as @a[tag=kitpvp.downed] if score @s kitpvp.bond = #killer kitpvp.game run tellraw @s {"text":"傀儡击杀玩家！此后召唤的傀儡拥有 36 生命和击退抗性。","color":"gold"}
execute as @a[tag=kitpvp.downed] if score @s kitpvp.bond = #killer kitpvp.game run scoreboard players set @s kitpvp.boost 1
