execute unless score #state kitpvp.game matches 1 run tellraw @s {"text":"当前没有进行中的对局。","color":"yellow"}
execute if score #state kitpvp.game matches 1 run function kitpvp:game/end_impl
