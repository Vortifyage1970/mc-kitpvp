scoreboard players set @s kitpvp.ot_hit 0
scoreboard players set #pool_size kitpvp.game 100
function kitpvp:util/random_index
execute if score #rng kitpvp.game matches 10..16 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：猪b吧这怎么这么菜啊！"}]
execute if score #rng kitpvp.game matches 41..43 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：这打野的走位我就觉得nmb离谱啊！"}]
execute if score #rng kitpvp.game matches 70..74 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：教教教，教牛魔酬宾教"}]
