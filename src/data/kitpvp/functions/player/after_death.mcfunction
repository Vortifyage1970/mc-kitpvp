# 重生后处理（doImmediateRespawn=true，原版已放好 spawnpoint）；由 tick 在 Health 归位、即原版重生真正完成后才调用——死亡当刻挂效果会被重生清掉
tag @s remove kitpvp.respawn_pending
tag @s remove kitpvp.assassin_hidden

# 出生点被水/方块占住时原版会把人丢到主大厅出生点，这里按锚点送回自己的出生点（见 04 §十一）
# 试炼场地的玩家不走大厅锚点，由 trial/respawn 送回自己那张试炼图的出生点
execute unless entity @s[tag=kitpvp.in_trial] unless entity @s[tag=kitpvp.in_pve] run function kitpvp:player/spawn_anchor

# 舔狗跟着重生：重生是跨区块传送，当刻不拉一把，狗可能留在旧区块里再也追不上（见 04 §十四）
execute if score @s kitpvp.kit matches 67 at @s run function kitpvp:skill/venus/dog_follow

function kitpvp:player/invincible

# 蓄力火箭跳：死亡时可能停在半空，蓄力与"满蓄力音效已响过"都要复位（tag 留着，重生后照常蓄力）
scoreboard players set @s kitpvp.rocket_charge 0
tag @s remove kitpvp.rocket_full

function kitpvp:player/restore_passives
execute if score @s kitpvp.kit matches 71 run function kitpvp:skill/pluto/respawn

# 药剂师的四条秘药是"每条命一套"：重生解锁并补满
execute if score @s kitpvp.kit matches 12 run function kitpvp:skill/alchemist/restock_elixir
execute if score @s kitpvp.kit matches 35 run function kitpvp:skill/tainted_alchemist/restock_elixir
execute if score @s kitpvp.kit matches 36 run function kitpvp:skill/chaos_alchemist/restock_elixir
execute if score @s kitpvp.kit matches 45 run function kitpvp:skill/chaos/start

playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.2

# 陷阱师：爆炸陷阱「死亡时补货」
execute if score @s kitpvp.kit matches 77 run function kitpvp:skill/zhanshishi/refill_boom

# 试炼场地：原地复活（不扣命、不回大厅）
execute if entity @s[tag=kitpvp.in_trial] run function kitpvp:trial/respawn
execute if score @s kitpvp.kit matches 78 run scoreboard players set @s kitpvp.empowered 0
execute if score @s kitpvp.kit matches 90 run scoreboard players set @s kitpvp.momentum 0
