# 豪宅：三块 48³ 模板拼成（6651 60 -46 / 6651 61 2 / 6621 61 -47，第三块是后加的西翼）。
# 模板只存方块（导出时关掉「包含实体」）；复原 = 先按区域清掉**所有实体**，再 place 方块，
# 最后用 summon 一条条把画 / 盔甲架 / 船 / 矿车摆回来（见 map/mansion/decor 与 04 §七.3）
kill @e[type=!minecraft:player,x=6621,y=60,z=-47,dx=127,dy=96,dz=98]
# ⚠ 顺序有意义：mansion3（西翼）和 mansion1 在 x 6651..6668 上重叠 18 格，两块在重叠区**内容不同**。
#   实测世界在重叠区与 mansion1 完全一致、与 mansion3 不一致 ⇒ 必须**先放 mansion3 再放 mansion1**，
#   让 mansion1 覆盖重叠区；反过来会把 mansion1 的部分房间刷成西翼的旧内容。
# BEGIN generated air
fill 6621 62 -7 6628 108 0 minecraft:air
fill 6629 62 -7 6636 108 0 minecraft:air
fill 6637 62 -7 6644 108 0 minecraft:air
fill 6645 94 -7 6652 108 0 minecraft:air
fill 6653 95 -47 6660 108 -40 minecraft:air
fill 6653 97 -39 6660 108 -32 minecraft:air
fill 6653 97 -31 6660 108 -24 minecraft:air
fill 6653 93 -23 6660 108 -16 minecraft:air
fill 6653 95 -15 6660 108 -8 minecraft:air
fill 6653 95 -7 6660 108 0 minecraft:air
fill 6661 94 -47 6668 108 -40 minecraft:air
fill 6661 99 -39 6668 108 -32 minecraft:air
fill 6661 99 -31 6668 108 -24 minecraft:air
fill 6661 97 -23 6668 108 -16 minecraft:air
fill 6661 97 -15 6668 108 -8 minecraft:air
fill 6661 95 -7 6668 108 0 minecraft:air
# END generated air
place template kitpvp:mansion3 6621 61 -47
# BEGIN generated air
fill 6651 95 -46 6658 107 -39 minecraft:air
fill 6651 95 -38 6658 107 -31 minecraft:air
fill 6651 94 -30 6658 107 -23 minecraft:air
fill 6651 94 -22 6658 107 -15 minecraft:air
fill 6651 95 -14 6658 107 -7 minecraft:air
fill 6651 95 -6 6658 107 1 minecraft:air
fill 6659 94 -46 6666 107 -39 minecraft:air
fill 6659 99 -38 6666 107 -31 minecraft:air
fill 6659 99 -30 6666 107 -23 minecraft:air
fill 6659 92 -22 6666 107 -15 minecraft:air
fill 6659 97 -14 6666 107 -7 minecraft:air
fill 6659 95 -6 6666 107 1 minecraft:air
fill 6667 94 -46 6674 107 -39 minecraft:air
fill 6667 99 -38 6674 107 -31 minecraft:air
fill 6667 99 -30 6674 107 -23 minecraft:air
fill 6667 97 -22 6674 107 -15 minecraft:air
fill 6667 93 -14 6674 107 -7 minecraft:air
fill 6667 95 -6 6674 107 1 minecraft:air
fill 6675 95 -46 6682 107 -39 minecraft:air
fill 6675 97 -38 6682 107 -31 minecraft:air
fill 6675 97 -30 6682 107 -23 minecraft:air
fill 6675 97 -22 6682 107 -15 minecraft:air
fill 6675 94 -14 6682 107 -7 minecraft:air
fill 6675 94 -6 6682 107 1 minecraft:air
fill 6683 61 -46 6690 107 -39 minecraft:air
fill 6683 61 -38 6690 107 -31 minecraft:air
fill 6683 61 -30 6690 107 -23 minecraft:air
fill 6683 61 -22 6690 107 -15 minecraft:air
fill 6683 61 -14 6690 107 -7 minecraft:air
fill 6683 61 -6 6690 107 1 minecraft:air
fill 6691 61 -46 6698 107 -39 minecraft:air
fill 6691 61 -38 6698 107 -31 minecraft:air
fill 6691 61 -30 6698 107 -23 minecraft:air
fill 6691 61 -22 6698 107 -15 minecraft:air
fill 6691 61 -14 6698 107 -7 minecraft:air
fill 6691 61 -6 6698 107 1 minecraft:air
# END generated air
place template kitpvp:mansion1 6651 60 -46
# BEGIN generated air
fill 6651 70 2 6658 108 9 minecraft:air
fill 6651 69 10 6658 108 17 minecraft:air
fill 6651 67 18 6658 108 25 minecraft:air
fill 6651 62 26 6658 108 33 minecraft:air
fill 6651 62 34 6658 108 41 minecraft:air
fill 6651 62 42 6658 108 49 minecraft:air
fill 6659 94 2 6666 108 9 minecraft:air
fill 6659 71 10 6666 108 17 minecraft:air
fill 6659 67 18 6666 108 25 minecraft:air
fill 6659 62 26 6666 108 33 minecraft:air
fill 6659 62 34 6666 108 41 minecraft:air
fill 6659 62 42 6666 108 49 minecraft:air
fill 6667 93 2 6674 108 9 minecraft:air
fill 6667 68 10 6674 108 17 minecraft:air
fill 6667 67 18 6674 108 25 minecraft:air
fill 6667 62 26 6674 108 33 minecraft:air
fill 6667 62 34 6674 108 41 minecraft:air
fill 6667 62 42 6674 108 49 minecraft:air
fill 6675 71 2 6682 108 9 minecraft:air
fill 6675 70 10 6682 108 17 minecraft:air
fill 6675 67 18 6682 108 25 minecraft:air
fill 6675 62 26 6682 108 33 minecraft:air
fill 6675 62 34 6682 108 41 minecraft:air
fill 6675 62 42 6682 108 49 minecraft:air
fill 6683 62 2 6690 108 9 minecraft:air
fill 6683 62 10 6690 108 17 minecraft:air
fill 6683 62 18 6690 108 25 minecraft:air
fill 6683 62 26 6690 108 33 minecraft:air
fill 6683 62 34 6690 108 41 minecraft:air
fill 6683 62 42 6690 108 49 minecraft:air
fill 6691 62 2 6698 108 9 minecraft:air
fill 6691 62 10 6698 108 17 minecraft:air
fill 6691 62 18 6698 108 25 minecraft:air
fill 6691 62 26 6698 108 33 minecraft:air
fill 6691 62 34 6698 108 41 minecraft:air
fill 6691 62 42 6698 108 49 minecraft:air
# END generated air
place template kitpvp:mansion2 6651 61 2
function kitpvp:map/mansion/decor
