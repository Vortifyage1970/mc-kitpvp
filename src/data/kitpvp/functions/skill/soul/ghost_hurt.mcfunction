# 受击进度限定玩家伤害。保留受害者坐标，只允许实际攻击者召唤。
advancement revoke @s only kitpvp:player/ghost_soul_attack
execute at @s on attacker if entity @s[type=player,tag=kitpvp.soul_ghost_active,scores={kitpvp.ghost_minion_cd=..0},distance=..8] run function kitpvp:summon/ghost_minion_pair
# 辞锋用同一受击事件锁定受害者，不能靠打怪传走旁人。
execute if entity @a[tag=kitpvp.soul_cizhi_active] run function kitpvp:skill/soul/cizhi_victim
