# 地球·74 汪警卫：速度 III + 虚弱 X 的僵尸，戴着玩家头颅（minecraft-heads #50486 Chase）
# Silent：本体不发出任何声音（含受伤、死亡）；只有在"被打到一下"退场时补一声狼嚎
# 换头像：只改下面 NBT 里 Properties.textures[0].Value 这一串
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.earth_minion","kitpvp.earth_minion_new","kitpvp.earth_patrolman"],CustomName:'{"text":"汪警卫","color":"gray"}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Silent:1b,Health:20.0f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}],HandItems:[{},{}],ArmorItems:[{},{},{},{id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Id:[I;504860,1,1,1],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzhlZjI3ZDQ0NWVjZGFmODZjYzE5ZDFhN2E2Mzc4ZjIxMzI0MTg2OGViYTg2NTRjYTkxNzRjNThmZmE1OTQxIn19fQ=="}]}}}}]}
execute as @e[tag=kitpvp.earth_patrolman] run effect give @s minecraft:speed infinite 2 true
execute as @e[tag=kitpvp.earth_patrolman] run effect give @s minecraft:weakness infinite 9 true
