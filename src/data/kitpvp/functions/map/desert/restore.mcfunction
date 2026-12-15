# 沙漠：4 张模板 2×2 拼回整图，各自原点在 x / z 上相隔 48。
# 模板只存方块（导出时关掉「包含实体」）；复原 = 先按区域清掉**所有实体**，再 place 方块，
# 最后用 summon 一条条把展示框 / 盔甲架 / 矿车摆回来（见 map/desert/decor 与 04 §七.3）
kill @e[type=!minecraft:player,x=-382,y=69,z=-97,dx=96,dy=99,dz=96]
# These are all intended.
# BEGIN generated air
fill -382 106 -97 -375 116 -90 minecraft:air
fill -382 106 -89 -375 116 -82 minecraft:air
fill -382 106 -81 -375 116 -74 minecraft:air
fill -382 106 -73 -375 116 -66 minecraft:air
fill -382 106 -65 -375 116 -58 minecraft:air
fill -382 106 -57 -375 116 -50 minecraft:air
fill -374 106 -97 -367 116 -90 minecraft:air
fill -374 84 -89 -367 116 -82 minecraft:air
fill -374 88 -81 -367 116 -74 minecraft:air
fill -374 85 -73 -367 116 -66 minecraft:air
fill -374 88 -65 -367 116 -58 minecraft:air
fill -374 88 -57 -367 116 -50 minecraft:air
fill -366 106 -97 -359 116 -90 minecraft:air
fill -366 85 -89 -359 116 -82 minecraft:air
fill -366 88 -81 -359 116 -74 minecraft:air
fill -366 87 -73 -359 116 -66 minecraft:air
fill -366 87 -65 -359 116 -58 minecraft:air
fill -366 85 -57 -359 116 -50 minecraft:air
fill -358 106 -97 -351 116 -90 minecraft:air
fill -358 88 -89 -351 116 -82 minecraft:air
fill -358 92 -81 -351 116 -74 minecraft:air
fill -358 85 -73 -351 116 -66 minecraft:air
fill -358 85 -65 -351 116 -58 minecraft:air
fill -358 85 -57 -351 116 -50 minecraft:air
fill -350 106 -97 -343 116 -90 minecraft:air
fill -350 86 -89 -343 116 -82 minecraft:air
fill -350 92 -81 -343 116 -74 minecraft:air
fill -350 85 -73 -343 116 -66 minecraft:air
fill -350 89 -65 -343 116 -58 minecraft:air
fill -350 95 -57 -343 116 -50 minecraft:air
fill -342 106 -97 -335 116 -90 minecraft:air
fill -342 86 -89 -335 116 -82 minecraft:air
fill -342 86 -81 -335 116 -74 minecraft:air
fill -342 85 -73 -335 116 -66 minecraft:air
fill -342 95 -65 -335 116 -58 minecraft:air
fill -342 97 -57 -335 116 -50 minecraft:air
# END generated air
place template kitpvp:desert1 -382 69 -97
# BEGIN generated air
fill -382 106 -49 -375 116 -42 minecraft:air
fill -382 106 -41 -375 116 -34 minecraft:air
fill -382 106 -33 -375 116 -26 minecraft:air
fill -382 106 -25 -375 116 -18 minecraft:air
fill -382 106 -17 -375 116 -10 minecraft:air
fill -382 106 -9 -375 116 -2 minecraft:air
fill -374 86 -49 -367 116 -42 minecraft:air
fill -374 89 -41 -367 116 -34 minecraft:air
fill -374 89 -33 -367 116 -26 minecraft:air
fill -374 88 -25 -367 116 -18 minecraft:air
fill -374 85 -17 -367 116 -10 minecraft:air
fill -374 106 -9 -367 116 -2 minecraft:air
fill -366 92 -49 -359 116 -42 minecraft:air
fill -366 85 -41 -359 116 -34 minecraft:air
fill -366 85 -33 -359 116 -26 minecraft:air
fill -366 88 -25 -359 116 -18 minecraft:air
fill -366 86 -17 -359 116 -10 minecraft:air
fill -366 106 -9 -359 116 -2 minecraft:air
fill -358 84 -49 -351 116 -42 minecraft:air
fill -358 84 -41 -351 116 -34 minecraft:air
fill -358 84 -33 -351 116 -26 minecraft:air
fill -358 94 -25 -351 116 -18 minecraft:air
fill -358 86 -17 -351 116 -10 minecraft:air
fill -358 106 -9 -351 116 -2 minecraft:air
fill -350 99 -49 -343 116 -42 minecraft:air
fill -350 99 -41 -343 116 -34 minecraft:air
fill -350 91 -33 -343 116 -26 minecraft:air
fill -350 85 -25 -343 116 -18 minecraft:air
fill -350 88 -17 -343 116 -10 minecraft:air
fill -350 106 -9 -343 116 -2 minecraft:air
fill -342 99 -49 -335 116 -42 minecraft:air
fill -342 99 -41 -335 116 -34 minecraft:air
fill -342 91 -33 -335 116 -26 minecraft:air
fill -342 85 -25 -335 116 -18 minecraft:air
fill -342 86 -17 -335 116 -10 minecraft:air
fill -342 106 -9 -335 116 -2 minecraft:air
# END generated air
place template kitpvp:desert2 -382 69 -49
# BEGIN generated air
fill -334 106 -97 -327 116 -90 minecraft:air
fill -334 86 -89 -327 116 -82 minecraft:air
fill -334 86 -81 -327 116 -74 minecraft:air
fill -334 87 -73 -327 116 -66 minecraft:air
fill -334 95 -65 -327 116 -58 minecraft:air
fill -334 97 -57 -327 116 -50 minecraft:air
fill -326 106 -97 -319 116 -90 minecraft:air
fill -326 84 -89 -319 116 -82 minecraft:air
fill -326 85 -81 -319 116 -74 minecraft:air
fill -326 85 -73 -319 116 -66 minecraft:air
fill -326 89 -65 -319 116 -58 minecraft:air
fill -326 95 -57 -319 116 -50 minecraft:air
fill -318 106 -97 -311 116 -90 minecraft:air
fill -318 88 -89 -311 116 -82 minecraft:air
fill -318 87 -81 -311 116 -74 minecraft:air
fill -318 85 -73 -311 116 -66 minecraft:air
fill -318 85 -65 -311 116 -58 minecraft:air
fill -318 85 -57 -311 116 -50 minecraft:air
fill -310 106 -97 -303 116 -90 minecraft:air
fill -310 85 -89 -303 116 -82 minecraft:air
fill -310 91 -81 -303 116 -74 minecraft:air
fill -310 91 -73 -303 116 -66 minecraft:air
fill -310 87 -65 -303 116 -58 minecraft:air
fill -310 86 -57 -303 116 -50 minecraft:air
fill -302 106 -97 -295 116 -90 minecraft:air
fill -302 87 -89 -295 116 -82 minecraft:air
fill -302 87 -81 -295 116 -74 minecraft:air
fill -302 86 -73 -295 116 -66 minecraft:air
fill -302 86 -65 -295 116 -58 minecraft:air
fill -302 86 -57 -295 116 -50 minecraft:air
fill -294 106 -97 -287 116 -90 minecraft:air
fill -294 106 -89 -287 116 -82 minecraft:air
fill -294 106 -81 -287 116 -74 minecraft:air
fill -294 106 -73 -287 116 -66 minecraft:air
fill -294 106 -65 -287 116 -58 minecraft:air
fill -294 106 -57 -287 116 -50 minecraft:air
# END generated air
place template kitpvp:desert3 -334 69 -97
# BEGIN generated air
fill -334 99 -49 -327 116 -42 minecraft:air
fill -334 99 -41 -327 116 -34 minecraft:air
fill -334 91 -33 -327 116 -26 minecraft:air
fill -334 83 -25 -327 116 -18 minecraft:air
fill -334 84 -17 -327 116 -10 minecraft:air
fill -334 106 -9 -327 116 -2 minecraft:air
fill -326 99 -49 -319 116 -42 minecraft:air
fill -326 99 -41 -319 116 -34 minecraft:air
fill -326 91 -33 -319 116 -26 minecraft:air
fill -326 84 -25 -319 116 -18 minecraft:air
fill -326 86 -17 -319 116 -10 minecraft:air
fill -326 106 -9 -319 116 -2 minecraft:air
fill -318 85 -49 -311 116 -42 minecraft:air
fill -318 84 -41 -311 116 -34 minecraft:air
fill -318 83 -33 -311 116 -26 minecraft:air
fill -318 94 -25 -311 116 -18 minecraft:air
fill -318 85 -17 -311 116 -10 minecraft:air
fill -318 106 -9 -311 116 -2 minecraft:air
fill -310 88 -49 -303 116 -42 minecraft:air
fill -310 85 -41 -303 116 -34 minecraft:air
fill -310 84 -33 -303 116 -26 minecraft:air
fill -310 88 -25 -303 116 -18 minecraft:air
fill -310 87 -17 -303 116 -10 minecraft:air
fill -310 106 -9 -303 116 -2 minecraft:air
fill -302 85 -49 -295 116 -42 minecraft:air
fill -302 88 -41 -295 116 -34 minecraft:air
fill -302 88 -33 -295 116 -26 minecraft:air
fill -302 86 -25 -295 116 -18 minecraft:air
fill -302 84 -17 -295 116 -10 minecraft:air
fill -302 106 -9 -295 116 -2 minecraft:air
fill -294 106 -49 -287 116 -42 minecraft:air
fill -294 106 -41 -287 116 -34 minecraft:air
fill -294 106 -33 -287 116 -26 minecraft:air
fill -294 106 -25 -287 116 -18 minecraft:air
fill -294 106 -17 -287 116 -10 minecraft:air
fill -294 106 -9 -287 116 -2 minecraft:air
# END generated air
place template kitpvp:desert4 -334 69 -49
function kitpvp:map/desert/decor
