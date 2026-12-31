tellraw @a [{"text":"◆　","color":"light_purple"},{"text":"坐杀博徒 已收束","color":"gray","bold":true},{"text":"　◆","color":"light_purple"}]
playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.6 1.2
tag @s remove kitpvp.ench_domain
scoreboard players set @s kitpvp.ench_domain_t 0
execute if entity @s[nbt={ActiveEffects:[{Id:10,Amplifier:3b}]}] run effect clear @s minecraft:regeneration
execute if entity @s[nbt={ActiveEffects:[{Id:1,Amplifier:1b}]}] run effect clear @s minecraft:speed

# 两个领域共用全服音轨。最后一个结束才停歌，否则移交歌词，不重置进度。
execute unless entity @a[tag=kitpvp.ench_domain] as @a[tag=nbs_allmypeopl] run function kitpvp:music/all_my_people/stop
execute if entity @s[tag=kitpvp.amp_lyric] run tag @a[tag=kitpvp.ench_domain,limit=1] add kitpvp.amp_lyric
tag @s remove kitpvp.amp_lyric
