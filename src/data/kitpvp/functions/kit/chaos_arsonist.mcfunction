# 混沌·纵火狂（kit = 37）：火抗+爆抗一套、火焰附加石剑；投「召唤暴徒」蛋在落点召一只随机暴徒，
# 场上的暴徒每 1-2 秒随机有一只自爆成苦力怕（见 skill/chaos_arsonist）
function kitpvp:util/clear_player

scoreboard players set @s kitpvp.kit 37
tag @s add kitpvp.selected

item replace entity @s armor.head with minecraft:chainmail_helmet{Unbreakable:1b,Enchantments:[{id:"minecraft:fire_protection",lvl:2},{id:"minecraft:blast_protection",lvl:2}]}
item replace entity @s armor.chest with minecraft:leather_chestplate{Unbreakable:1b,display:{color:16711680},Enchantments:[{id:"minecraft:fire_protection",lvl:2},{id:"minecraft:blast_protection",lvl:2},{id:"minecraft:protection",lvl:2}]}
item replace entity @s armor.legs with minecraft:leather_leggings{Unbreakable:1b,display:{color:16711680},Enchantments:[{id:"minecraft:fire_protection",lvl:2},{id:"minecraft:blast_protection",lvl:2},{id:"minecraft:protection",lvl:2}]}
item replace entity @s armor.feet with minecraft:chainmail_boots{Unbreakable:1b,Enchantments:[{id:"minecraft:fire_protection",lvl:2},{id:"minecraft:blast_protection",lvl:2}]}

item replace entity @s weapon.mainhand with minecraft:stone_sword{Unbreakable:1b,Enchantments:[{id:"minecraft:fire_aspect",lvl:1}]}

give @s minecraft:cooked_chicken 18
# 打火石只剩 8 次：有限耐久，代替原图的岩浆桶
give @s minecraft:flint_and_steel{Damage:56,display:{Name:'{"text":"打火石","color":"gold"}'}}

scoreboard players set @s kitpvp.cd 200
# 开局直接补满 3 个蛋
function kitpvp:skill/chaos_arsonist/give_egg
function kitpvp:skill/chaos_arsonist/give_egg
function kitpvp:skill/chaos_arsonist/give_egg

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"混沌·纵火狂","color":"dark_purple","bold":true}]
tellraw @s [{"text":"投出「召唤暴徒」蛋召一只暴徒（不打你）；每 10 秒补 1 个（上限 3）","color":"dark_gray"}]
