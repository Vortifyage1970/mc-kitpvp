# 由 tools/gen_soul_potions.py 从 表/里/混沌 药剂师的 give_* 生成 —— 不要手改，改完跑一次工具。
# 池子共 20 瓶：先 8 位随机数(0..255) 对 #cz20(=20) 取模得 0..19，再按编号 give。
# 与源文件唯一区别：NBT 最前面多插 KitSoulPotion:1b（魂石到期按它 clear 掉）。
scoreboard players set @s kitpvp.soul_potion_rng 0
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 1
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 2
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 4
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 8
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 16
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 32
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 64
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng 128
scoreboard players operation @s kitpvp.soul_potion_rng %= #cz20 kitpvp.game

# 0  alchemist/give_speed
execute if score @s kitpvp.soul_potion_rng matches 0 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:1b,Amplifier:2b,Duration:320,ShowParticles:0b}],CustomPotionColor:3394815,display:{Name:'{"text":"迅捷药剂","color":"aqua"}'}} 1
# 1  alchemist/give_regen
execute if score @s kitpvp.soul_potion_rng matches 1 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:10b,Amplifier:1b,Duration:320,ShowParticles:0b}],CustomPotionColor:16740264,display:{Name:'{"text":"再生药剂","color":"light_purple"}'}} 1
# 2  alchemist/give_jump
execute if score @s kitpvp.soul_potion_rng matches 2 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:8b,Amplifier:9b,Duration:200,ShowParticles:0b}],CustomPotionColor:9234010,display:{Name:'{"text":"跳跃药剂","color":"green"}'}} 1
# 3  alchemist/give_invis
execute if score @s kitpvp.soul_potion_rng matches 3 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:14b,Amplifier:0b,Duration:320,ShowParticles:0b}],CustomPotionColor:14211288,display:{Name:'{"text":"隐匿药剂","color":"gray"}'}} 1
# 4  alchemist/give_elixir_fire_res
execute if score @s kitpvp.soul_potion_rng matches 4 run give @s minecraft:potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:12b,Amplifier:0b,Duration:3600,ShowParticles:0b}],CustomPotionColor:16751164,display:{Name:'{"text":"抗火药水","color":"gold"}'}} 1
# 5  alchemist/give_elixir_strength
execute if score @s kitpvp.soul_potion_rng matches 5 run give @s minecraft:potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:5b,Amplifier:0b,Duration:800,ShowParticles:0b}],CustomPotionColor:12597547,display:{Name:'{"text":"力量药水","color":"red"}'}} 1
# 6  alchemist/give_elixir_slow_fall
execute if score @s kitpvp.soul_potion_rng matches 6 run give @s minecraft:potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:28b,Amplifier:0b,Duration:1800,ShowParticles:0b}],CustomPotionColor:15263999,display:{Name:'{"text":"缓降药水","color":"aqua"}'}} 1
# 7  alchemist/give_elixir_turtle
execute if score @s kitpvp.soul_potion_rng matches 7 run give @s minecraft:potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:2b,Amplifier:3b,Duration:800,ShowParticles:0b},{Id:11b,Amplifier:2b,Duration:800,ShowParticles:0b}],CustomPotionColor:2600544,display:{Name:'{"text":"神龟药水","color":"dark_green"}'}} 1
# 8  tainted_alchemist/give_weak
execute if score @s kitpvp.soul_potion_rng matches 8 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:18b,Amplifier:0b,Duration:400,ShowParticles:0b}],CustomPotionColor:13619151,display:{Name:'{"text":"虚弱药水","color":"gray"}'}} 1
# 9  tainted_alchemist/give_slow
execute if score @s kitpvp.soul_potion_rng matches 9 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:2b,Amplifier:3b,Duration:500,ShowParticles:0b}],CustomPotionColor:3096512,display:{Name:'{"text":"缓慢药水","color":"dark_gray"}'}} 1
# 10  tainted_alchemist/give_hurt
execute if score @s kitpvp.soul_potion_rng matches 10 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:7b,Amplifier:1b,Duration:1,ShowParticles:0b}],CustomPotionColor:16723245,display:{Name:'{"text":"伤害药水","color":"red"}'}} 1
# 11  tainted_alchemist/give_elixir_poison
execute if score @s kitpvp.soul_potion_rng matches 11 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:19b,Amplifier:0b,Duration:1400,ShowParticles:0b}],CustomPotionColor:3066944,display:{Name:'{"text":"剧毒药水","color":"green"}'}} 1
# 12  tainted_alchemist/give_elixir_wither
execute if score @s kitpvp.soul_potion_rng matches 12 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:20b,Amplifier:2b,Duration:600,ShowParticles:0b}],CustomPotionColor:7020448,display:{Name:'{"text":"凋零药水","color":"dark_gray"}'}} 1
# 13  tainted_alchemist/give_elixir_jump
execute if score @s kitpvp.soul_potion_rng matches 13 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:8b,Amplifier:100b,Duration:100,ShowParticles:0b}],CustomPotionColor:16766720,display:{Name:'{"text":"跳跃太高药水","color":"yellow"}'}} 1
# 14  chaos_alchemist/give_ipecac
execute if score @s kitpvp.soul_potion_rng matches 14 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:11b,Amplifier:2b,Duration:400},{Id:4b,Amplifier:6b,Duration:400},{Id:19b,Amplifier:0b,Duration:800,ShowParticles:0b}],CustomPotionColor:12632256,display:{Name:'{"text":"吐根酊","color":"gray"}'}} 1
# 15  chaos_alchemist/give_relaxant
execute if score @s kitpvp.soul_potion_rng matches 15 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:10b,Amplifier:1b,Duration:200},{Id:14b,Amplifier:0b,Duration:300},{Id:25b,Amplifier:0b,Duration:200},{Id:18b,Amplifier:0b,Duration:500,ShowParticles:0b}],CustomPotionColor:16744192,display:{Name:'{"text":"肌肉松弛剂","color":"yellow"}'}} 1
# 16  chaos_alchemist/give_adrenaline
execute if score @s kitpvp.soul_potion_rng matches 16 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:1b,Amplifier:1b,Duration:500},{Id:22b,Amplifier:4b,Duration:850},{Id:19b,Amplifier:1b,Duration:800,ShowParticles:0b}],CustomPotionColor:65535,display:{Name:'{"text":"肾上腺素","color":"aqua"}'}} 1
# 17  chaos_alchemist/give_elixir_amphetamine
execute if score @s kitpvp.soul_potion_rng matches 17 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:1b,Amplifier:1b,Duration:2000},{Id:8b,Amplifier:1b,Duration:2000},{Id:11b,Amplifier:0b,Duration:600},{Id:9b,Amplifier:0b,Duration:3000,ShowParticles:0b}],CustomPotionColor:16777215,display:{Name:'{"text":"苯丙胺","color":"white"}'}} 1
# 18  chaos_alchemist/give_elixir_anodyne
execute if score @s kitpvp.soul_potion_rng matches 18 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:5b,Amplifier:1b,Duration:400},{Id:15b,Amplifier:0b,Duration:300},{Id:7b,Amplifier:0b,Duration:1},{Id:20b,Amplifier:1b,Duration:400,ShowParticles:0b}],CustomPotionColor:14276889,display:{Name:'{"text":"安乐剂","color":"light_purple"}'}} 1
# 19  chaos_alchemist/give_elixir_somatropin
execute if score @s kitpvp.soul_potion_rng matches 19 run give @s minecraft:splash_potion{KitSoulPotion:1b,Potion:"minecraft:awkward",CustomPotionEffects:[{Id:10b,Amplifier:6b,Duration:80},{Id:21b,Amplifier:4b,Duration:1000},{Id:2b,Amplifier:3b,Duration:1200},{Id:17b,Amplifier:39b,Duration:1600,ShowParticles:0b}],CustomPotionColor:2,display:{Name:'{"text":"生长激素","color":"dark_green"}'}} 1
