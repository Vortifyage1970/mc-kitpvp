execute if score @s kitpvp.momentum matches 400 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：帅，otto！"}]
execute if score @s kitpvp.momentum matches 400 unless score @s kitpvp.wolves matches 1.. run give @s minecraft:donkey_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"生成b三狼","italic":false}'},KitSkillOtto:1b}
execute if score @s kitpvp.momentum matches 400 run scoreboard players set @s kitpvp.wolves 1
playsound minecraft:entity.player.attack.knockback player @a[distance=..12] ~ ~ ~ 1 1
