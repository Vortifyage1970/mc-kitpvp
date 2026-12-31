# 个性化成就：通关第一波
execute if score #pve_wave kitpvp.game matches 1 as @a[tag=kitpvp.in_pve] run advancement grant @s only kitpvp:profile/ev/pve_wave1
# 一波清干净
execute if score #pve_wave kitpvp.game matches 8.. run function kitpvp:pve/win
execute if score #pve_wave kitpvp.game matches ..7 run scoreboard players set #pve kitpvp.game 2
execute if score #pve_wave kitpvp.game matches ..7 run scoreboard players set #pve_timer kitpvp.game 300
execute if score #pve_wave kitpvp.game matches ..7 run tellraw @a [{"text":"[尸潮] ","color":"red","bold":true},{"text":"这一波清完了。15 秒后下一波。","color":"green"}]
execute if score #pve_wave kitpvp.game matches ..7 as @a[tag=kitpvp.in_pve] at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.2
