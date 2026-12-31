execute if entity @s[tag=kitpvp.tep_a] if score @s kitpvp.tep_face matches 0 positioned ~ ~0.9 ~ run function kitpvp:fx/portal_a
execute if entity @s[tag=kitpvp.tep_a] if score @s kitpvp.tep_face matches 1.. run function kitpvp:fx/portal_a
execute if entity @s[tag=kitpvp.tep_b] if score @s kitpvp.tep_face matches 0 positioned ~ ~0.9 ~ run function kitpvp:fx/portal_b
execute if entity @s[tag=kitpvp.tep_b] if score @s kitpvp.tep_face matches 1.. run function kitpvp:fx/portal_b
