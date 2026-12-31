# 8 波全清 → 通关
title @a[tag=kitpvp.in_pve] times 10 60 20
title @a[tag=kitpvp.in_pve] title {"text":"尸潮退去","color":"gold","bold":true}
title @a[tag=kitpvp.in_pve] subtitle {"text":"八波全清","color":"yellow"}
tellraw @a [{"text":"[尸潮] ","color":"red","bold":true},{"text":"通关！八波全清。","color":"gold","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~ 1 1
# 个性化成就：通关（任意职业 / 单人 / 指定职业）
execute as @a[tag=kitpvp.in_pve] run advancement grant @s only kitpvp:profile/ev/pve_clear
# 单人通关：冥王星（kit 71）不计入（鹦鹉挂机太容易）
execute if score #pve_top kitpvp.game matches 1 as @a[tag=kitpvp.in_pve,tag=!kitpvp.bonus_used] unless score @s kitpvp.kit matches 71 run advancement grant @s only kitpvp:profile/ev/pve_clear_solo
execute as @a[tag=kitpvp.in_pve] if score @s kitpvp.kit matches 71 run advancement grant @s only kitpvp:profile/ev/pve_clear_pluto
execute as @a[tag=kitpvp.in_pve] if score @s kitpvp.kit matches 28 run advancement grant @s only kitpvp:profile/ev/pve_clear_ghost
execute as @a[tag=kitpvp.in_pve] if score @s kitpvp.kit matches 5 run advancement grant @s only kitpvp:profile/ev/pve_clear_arsonist
execute as @a[tag=kitpvp.in_pve] if score @s kitpvp.kit matches 27 run advancement grant @s only kitpvp:profile/ev/pve_clear_arsonist
execute as @a[tag=kitpvp.in_pve] if score @s kitpvp.kit matches 15 run advancement grant @s only kitpvp:profile/ev/pve_clear_enchanter
execute as @a[tag=kitpvp.in_pve] if score @s kitpvp.kit matches 8 run advancement grant @s only kitpvp:profile/ev/pve_clear_enderman
execute as @a[tag=kitpvp.in_pve] if score @s kitpvp.kit matches 33 run advancement grant @s only kitpvp:profile/ev/pve_clear_enderman
function kitpvp:pve/end
