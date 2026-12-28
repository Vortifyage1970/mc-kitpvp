bossbar set kitpvp:pve players @a[tag=kitpvp.in_pve]
execute if score #pve kitpvp.game matches 2 run bossbar set kitpvp:pve name {"text":"准备中… 下一波马上来","color":"yellow"}
execute if score #pve kitpvp.game matches 1 run bossbar set kitpvp:pve name {"text":"第 ","color":"red","extra":[{"score":{"name":"#pve_wave","objective":"kitpvp.game"}},{"text":" / 8 波 · 剩余 "},{"score":{"name":"#pve_left","objective":"kitpvp.game"}},{"text":" 只 · "},{"score":{"name":"#seconds","objective":"kitpvp.game"}},{"text":" 秒"}]}
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 1 run bossbar set kitpvp:pve value 1
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 2 run bossbar set kitpvp:pve value 2
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 3 run bossbar set kitpvp:pve value 3
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 4 run bossbar set kitpvp:pve value 4
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 5 run bossbar set kitpvp:pve value 5
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 6 run bossbar set kitpvp:pve value 6
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 7 run bossbar set kitpvp:pve value 7
execute if score #pve kitpvp.game matches 1 if score #pve_wave kitpvp.game matches 8 run bossbar set kitpvp:pve value 8
execute if score #pve kitpvp.game matches 2 run bossbar set kitpvp:pve value 0
