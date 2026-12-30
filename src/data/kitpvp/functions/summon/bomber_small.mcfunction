# 小炸弹：在落点上方一格召唤瞬爆苦力怕（避免卡进放置面的方块），半径 1（mobGriefing 已关，不破坏地形）
summon minecraft:creeper ~ ~1 ~ {Tags:["kitpvp.bomb","kitpvp.bomb_small"],CustomName:'{"text":"小炸弹","color":"gold"}',CustomNameVisible:1b,ignited:1b,Fuse:0s,ExplosionRadius:1b}
execute if entity @s[type=player,tag=kitpvp.pve_fighting] run tag @e[tag=kitpvp.bomb_small,tag=!kitpvp.pve_ally,tag=!kitpvp.wave_unit,distance=..2,sort=nearest,limit=1] add kitpvp.pve_ally
