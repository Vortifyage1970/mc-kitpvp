particle minecraft:spit ~ ~0.2 ~ 0.36 0.32 0.36 0.05 9 normal
# 恶魔口水的状态效果由物品的原版自定义药水效果处理；此处只处理落地音效
tag @s add kitpvp.civil_demon_burst
execute at @s run playsound minecraft:entity.blaze.shoot master @a ~ ~ ~ 1 0.7
