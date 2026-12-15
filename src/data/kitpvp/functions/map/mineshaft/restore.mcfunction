# 矿井：2×2×2 共 8 块 48³ 模板（逐层深入地底）；模板只存方块（导出时忽略实体），复原 = 先按并集清实体，再逐块 place；落点 = 各自结构方块坐标
# 并集盒：x 4953..5048 / y 38..133 / z 4978..5073
kill @e[type=!minecraft:player,x=4953,y=38,z=4978,dx=96,dy=96,dz=96]
place template kitpvp:mineshaft1 4953 38 4978
place template kitpvp:mineshaft2 4953 86 4978
place template kitpvp:mineshaft3 5001 38 4978
place template kitpvp:mineshaft4 5001 86 4978
place template kitpvp:mineshaft5 4953 38 5026
place template kitpvp:mineshaft6 4953 86 5026
place template kitpvp:mineshaft7 5001 38 5026
place template kitpvp:mineshaft8 5001 86 5026

# ---- 模板只存方块（导出时忽略了实体），下面 4 个按存档原样补回 ----
# 画「泳池」(variant pool)：Pos 4988.0 80.5 5004.969 / facing 2 / 锚块 Tile 4988,80,5004
summon minecraft:painting 4988.0 80.5 5004.969 {Pos:[4988.0d,80.5d,5004.969d],facing:2b,TileX:4988,TileY:80,TileZ:5004,variant:"minecraft:pool"}
# 展示框（木锹，ItemRotation 4 = 转了 4 步，Invulnerable 防被打掉）
summon minecraft:item_frame 4999.5 64.5 5016.969 {Pos:[4999.5d,64.5d,5016.969d],Facing:2b,TileX:4999,TileY:64,TileZ:5016,ItemRotation:4b,Invulnerable:1b,Item:{id:"minecraft:wooden_shovel",Count:1b,tag:{Damage:0}}}
# 运输矿车 ×2（都是空的；Rotation 按存档）
summon minecraft:chest_minecart 4987.25 78.0625 4997.75 {Rotation:[-45.0f,0.0f],Items:[]}
summon minecraft:chest_minecart 4998.628 78.0 5014.788 {Rotation:[0.0f,0.0f],Items:[]}
