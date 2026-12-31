# 仅记录本次新增的区块票，不撤销原有常加载。9 个区块覆盖场地和六格外壳。
tellraw @a[tag=kitpvp.pve_queued] {"text":"正在准备竞技场…","color":"gold"}
scoreboard players set #arena_load kitpvp.game 100
execute store success score #arena_chunk0 kitpvp.game run forceload add 986 986
execute store success score #arena_chunk1 kitpvp.game run forceload add 986 992
execute store success score #arena_chunk2 kitpvp.game run forceload add 986 1008
execute store success score #arena_chunk3 kitpvp.game run forceload add 992 986
execute store success score #arena_chunk4 kitpvp.game run forceload add 992 992
execute store success score #arena_chunk5 kitpvp.game run forceload add 992 1008
execute store success score #arena_chunk6 kitpvp.game run forceload add 1008 986
execute store success score #arena_chunk7 kitpvp.game run forceload add 1008 992
execute store success score #arena_chunk8 kitpvp.game run forceload add 1008 1008
schedule function kitpvp:pve/wait 1t replace
