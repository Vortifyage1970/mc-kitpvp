# 竞技场潜影贝清理：入场、整局结束、以及第 10 波（潜影贝干扰波）结束后调用。
# 范围放大到整块竞技场周边，且不看标签——避免漏掉召唤物 tag 或残留的飞行中潜影弹。
execute in minecraft:overworld run kill @e[type=minecraft:shulker,tag=kitpvp.pve_mob]
execute in minecraft:overworld run kill @e[type=minecraft:shulker_bullet,tag=kitpvp.arena_shell_shot]
execute in minecraft:overworld run kill @e[type=minecraft:shulker,x=880,y=-64,z=880,dx=240,dy=384,dz=240]
execute in minecraft:overworld run kill @e[type=minecraft:shulker_bullet,x=880,y=-64,z=880,dx=240,dy=384,dz=240]
