particle minecraft:spit ~ ~0.2 ~ 0.36 0.32 0.36 0.05 9 normal
# 普通口水落地：4 格内的玩家（含投掷者）反胃 II 20 秒（原版喷溅语义）
tag @s add kitpvp.civil_spit_burst
execute at @s run playsound minecraft:entity.generic.splash master @a ~ ~ ~ 1 0.8
