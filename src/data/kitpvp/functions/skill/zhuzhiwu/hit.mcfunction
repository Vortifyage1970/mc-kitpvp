# 被动「辞锋」：命中任意实体时判定（advancement player_hurt_entity 驱动，先撤销再判定）
advancement revoke @s only kitpvp:player/zhuzhiwu_hit
execute if score @s kitpvp.kit matches 97 run function kitpvp:skill/zhuzhiwu/hit_roll
# 烛之武魂石：与职业无关，20 秒内每次攻击 20% 几率传送对手
execute if entity @s[tag=kitpvp.soul_cizhi_active] run function kitpvp:skill/soul/cizhi_hit_roll
