# 全员阵亡 → 失败
title @a[tag=kitpvp.in_pve] times 10 60 20
title @a[tag=kitpvp.in_pve] title {"text":"全员倒下","color":"red","bold":true}
title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 "}
execute if score #pve_wave kitpvp.game matches 1 run title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 1 波","color":"gray"}
execute if score #pve_wave kitpvp.game matches 2 run title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 2 波","color":"gray"}
execute if score #pve_wave kitpvp.game matches 3 run title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 3 波","color":"gray"}
execute if score #pve_wave kitpvp.game matches 4 run title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 4 波","color":"gray"}
execute if score #pve_wave kitpvp.game matches 5 run title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 5 波","color":"gray"}
execute if score #pve_wave kitpvp.game matches 6 run title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 6 波","color":"gray"}
execute if score #pve_wave kitpvp.game matches 7 run title @a[tag=kitpvp.in_pve] subtitle {"text":"止步第 7 波","color":"gray"}
execute if score #pve_wave kitpvp.game matches 8 run title @a[tag=kitpvp.in_pve] subtitle {"text":"倒在首领脚下","color":"gray"}
tellraw @a [{"text":"[尸潮] ","color":"red","bold":true},{"text":"全员阵亡，本局结束。","color":"gray"}]
advancement grant @a[tag=kitpvp.in_pve] only kitpvp:profile/arena_failed
function kitpvp:pve/end
