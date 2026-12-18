# 8 波全清 → 通关
title @a[tag=kitpvp.in_pve] times 10 60 20
title @a[tag=kitpvp.in_pve] title {"text":"尸潮退去","color":"gold","bold":true}
title @a[tag=kitpvp.in_pve] subtitle {"text":"八波全清","color":"yellow"}
tellraw @a [{"text":"[尸潮] ","color":"red","bold":true},{"text":"通关！八波全清。","color":"gold","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~ 1 1
function kitpvp:pve/end
