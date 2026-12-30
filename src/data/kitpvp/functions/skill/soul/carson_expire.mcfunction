scoreboard players set #caster kitpvp.tep_pid -1
scoreboard players operation #caster kitpvp.tep_pid = @s kitpvp.tep_pid
execute as @a if score @s kitpvp.tep_pid = #caster kitpvp.tep_pid run title @s actionbar {"text":"魂石·纵火：5 只暴徒已全部登场","color":"red"}
kill @s
