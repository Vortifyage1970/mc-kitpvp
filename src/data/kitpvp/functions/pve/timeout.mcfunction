title @a[tag=kitpvp.in_pve] title {"text":"时间耗尽","color":"red"}
tellraw @a[tag=kitpvp.in_pve] [{"text":"第 "},{"score":{"name":"#pve_wave","objective":"kitpvp.game"}},{"text":" 波超时，挑战结束。"}]
advancement grant @a[tag=kitpvp.in_pve] only kitpvp:profile/arena_failed
function kitpvp:pve/end
