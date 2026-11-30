# @s = 挨了一下的汪警卫：先嚎一声，再像真玩家退服一样凭空消失
# 先挪走再 kill：死亡动画与死亡音都发生在世界底下，玩家这边只看到它消失
# 用 translate 而不是手写文本：multiplayer.player.left 就是原版玩家退出那条
execute at @s run playsound minecraft:entity.wolf.howl master @a ~ ~ ~ 1.0 1.0
tellraw @a {"translate":"multiplayer.player.left","with":[{"text":"汪警卫"}],"color":"yellow"}
tp @s ~ -100 ~
kill @s
