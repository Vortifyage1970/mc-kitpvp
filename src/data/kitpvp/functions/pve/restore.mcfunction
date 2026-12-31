# Cropped from world/generated/kitpvp/structures/trial_arena1.nbt (968a1a81).
execute if score #pve kitpvp.game matches 0 run function kitpvp:pve/cleanup_allies
execute store success score #arena_restored kitpvp.game run place template kitpvp:pve_arena1 992 47 992
execute if score #arena_restored kitpvp.game matches 1 run kill @e[type=item,x=992,y=47,z=992,dx=23,dy=11,dz=17]
execute if score #arena_restored kitpvp.game matches 1 run kill @e[type=experience_orb,x=992,y=47,z=992,dx=23,dy=11,dz=17]
execute if score #arena_restored kitpvp.game matches 1 run scoreboard players set #arena_dirty kitpvp.game 0
execute if score #arena_restored kitpvp.game matches 1 run function kitpvp:pve/walls
