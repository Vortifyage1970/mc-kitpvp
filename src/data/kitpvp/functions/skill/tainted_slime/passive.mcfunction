# 被动没有常驻效果，只挂"可蓄力"的 tag；蓄力本身每刻由 tick → skill/tainted_slime/charge 结算
tag @s add kitpvp.rocket_jump
scoreboard players set @s kitpvp.rocket_charge 0
scoreboard players add @s kitpvp.trap_jump_used 0
scoreboard players operation @s kitpvp.rocket_last = @s kitpvp.trap_jump_used
