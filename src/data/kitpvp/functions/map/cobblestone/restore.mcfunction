# 君士坦丁堡：9 张模板按 3×3 拼回整图，原点 = -58 57 -5046 起，x 每列 +48、z 每行 +48。
# 世界里的保存用结构方块（mode=SAVE）记录的正是这 9 个原点，别按"沿 z 排 9 块"去理解。
# 地图本体是 104×108：只有第 3 列 8 格、第 3 行 12 格有方块，所以 cobblestone3/6/9 很薄。
# 模板只存方块（导出时关掉「包含实体」，导出角点上的 structure_block 也已剥掉），故不需要 decor。
# 复原固定三步的前两步（见 04 §七）：① 按 3×3 并集清空实体 ② place 方块
kill @e[type=!minecraft:player,x=-58,y=57,z=-5046,dx=144,dy=96,dz=144]
# BEGIN generated air
fill -50 74 -5038 -43 104 -5031 minecraft:air
fill -50 74 -5030 -43 104 -5023 minecraft:air
fill -50 74 -5022 -43 104 -5015 minecraft:air
fill -50 74 -5014 -43 104 -5007 minecraft:air
fill -50 74 -5006 -43 104 -4999 minecraft:air
fill -42 74 -5046 -35 104 -5039 minecraft:air
fill -42 62 -5038 -35 104 -5031 minecraft:air
fill -42 69 -5030 -35 104 -5023 minecraft:air
fill -42 69 -5022 -35 104 -5015 minecraft:air
fill -42 68 -5014 -35 104 -5007 minecraft:air
fill -42 68 -5006 -35 104 -4999 minecraft:air
fill -34 74 -5046 -27 104 -5039 minecraft:air
fill -34 63 -5038 -27 104 -5031 minecraft:air
fill -34 74 -5030 -27 104 -5023 minecraft:air
fill -34 74 -5022 -27 104 -5015 minecraft:air
fill -34 62 -5014 -27 104 -5007 minecraft:air
fill -34 70 -5006 -27 104 -4999 minecraft:air
fill -26 74 -5046 -19 104 -5039 minecraft:air
fill -26 62 -5038 -19 104 -5031 minecraft:air
fill -26 74 -5030 -19 104 -5023 minecraft:air
fill -26 74 -5022 -19 104 -5015 minecraft:air
fill -26 68 -5014 -19 104 -5007 minecraft:air
fill -26 70 -5006 -19 104 -4999 minecraft:air
fill -18 74 -5046 -11 104 -5039 minecraft:air
fill -18 76 -5038 -11 104 -5031 minecraft:air
fill -18 80 -5030 -11 104 -5023 minecraft:air
fill -18 68 -5022 -11 104 -5015 minecraft:air
fill -18 68 -5014 -11 104 -5007 minecraft:air
fill -18 67 -5006 -11 104 -4999 minecraft:air
# END generated air
place template kitpvp:cobblestone1 -58 57 -5046
# BEGIN generated air
fill -10 74 -5046 -3 104 -5039 minecraft:air
fill -10 66 -5038 -3 104 -5031 minecraft:air
fill -10 78 -5030 -3 104 -5023 minecraft:air
fill -10 62 -5022 -3 104 -5015 minecraft:air
fill -10 64 -5014 -3 104 -5007 minecraft:air
fill -10 64 -5006 -3 104 -4999 minecraft:air
fill -2 74 -5046 5 104 -5039 minecraft:air
fill -2 68 -5038 5 104 -5031 minecraft:air
fill -2 66 -5030 5 104 -5023 minecraft:air
fill -2 62 -5022 5 104 -5015 minecraft:air
fill -2 66 -5014 5 104 -5007 minecraft:air
fill -2 65 -5006 5 104 -4999 minecraft:air
fill 6 74 -5046 13 104 -5039 minecraft:air
fill 6 67 -5038 13 104 -5031 minecraft:air
fill 6 67 -5030 13 104 -5023 minecraft:air
fill 6 67 -5022 13 104 -5015 minecraft:air
fill 6 62 -5014 13 104 -5007 minecraft:air
fill 6 65 -5006 13 104 -4999 minecraft:air
fill 14 74 -5046 21 104 -5039 minecraft:air
fill 14 68 -5038 21 104 -5031 minecraft:air
fill 14 69 -5030 21 104 -5023 minecraft:air
fill 14 67 -5022 21 104 -5015 minecraft:air
fill 14 62 -5014 21 104 -5007 minecraft:air
fill 14 82 -5006 21 104 -4999 minecraft:air
fill 22 74 -5046 29 104 -5039 minecraft:air
fill 22 66 -5038 29 104 -5031 minecraft:air
fill 22 66 -5030 29 104 -5023 minecraft:air
fill 22 66 -5022 29 104 -5015 minecraft:air
fill 22 62 -5014 29 104 -5007 minecraft:air
fill 22 87 -5006 29 104 -4999 minecraft:air
fill 30 75 -5038 37 104 -5031 minecraft:air
fill 30 74 -5030 37 104 -5023 minecraft:air
fill 30 74 -5022 37 104 -5015 minecraft:air
fill 30 74 -5014 37 104 -5007 minecraft:air
fill 30 74 -5006 37 104 -4999 minecraft:air
# END generated air
place template kitpvp:cobblestone2 -10 57 -5046
# BEGIN generated air
fill 46 58 -5046 53 104 -5039 minecraft:air
fill 46 58 -5038 53 104 -5031 minecraft:air
fill 46 58 -5030 53 104 -5023 minecraft:air
fill 46 58 -5022 53 104 -5015 minecraft:air
fill 46 58 -5014 53 104 -5007 minecraft:air
fill 46 58 -5006 53 104 -4999 minecraft:air
fill 54 58 -5046 61 104 -5039 minecraft:air
fill 54 58 -5038 61 104 -5031 minecraft:air
fill 54 58 -5030 61 104 -5023 minecraft:air
fill 54 58 -5022 61 104 -5015 minecraft:air
fill 54 58 -5014 61 104 -5007 minecraft:air
fill 54 58 -5006 61 104 -4999 minecraft:air
fill 62 58 -5046 69 104 -5039 minecraft:air
fill 62 58 -5038 69 104 -5031 minecraft:air
fill 62 58 -5030 69 104 -5023 minecraft:air
fill 62 58 -5022 69 104 -5015 minecraft:air
fill 62 58 -5014 69 104 -5007 minecraft:air
fill 62 58 -5006 69 104 -4999 minecraft:air
fill 70 58 -5046 77 104 -5039 minecraft:air
fill 70 58 -5038 77 104 -5031 minecraft:air
fill 70 58 -5030 77 104 -5023 minecraft:air
fill 70 58 -5022 77 104 -5015 minecraft:air
fill 70 58 -5014 77 104 -5007 minecraft:air
fill 70 58 -5006 77 104 -4999 minecraft:air
fill 78 58 -5046 85 104 -5039 minecraft:air
fill 78 58 -5038 85 104 -5031 minecraft:air
fill 78 58 -5030 85 104 -5023 minecraft:air
fill 78 58 -5022 85 104 -5015 minecraft:air
fill 78 58 -5014 85 104 -5007 minecraft:air
fill 78 58 -5006 85 104 -4999 minecraft:air
# END generated air
place template kitpvp:cobblestone3 38 57 -5046
# BEGIN generated air
fill -50 74 -4998 -43 104 -4991 minecraft:air
fill -50 74 -4990 -43 104 -4983 minecraft:air
fill -50 74 -4982 -43 104 -4975 minecraft:air
fill -50 74 -4974 -43 104 -4967 minecraft:air
fill -50 75 -4966 -43 104 -4959 minecraft:air
fill -50 75 -4958 -43 104 -4951 minecraft:air
fill -42 63 -4998 -35 104 -4991 minecraft:air
fill -42 67 -4990 -35 104 -4983 minecraft:air
fill -42 67 -4982 -35 104 -4975 minecraft:air
fill -42 67 -4974 -35 104 -4967 minecraft:air
fill -42 66 -4966 -35 104 -4959 minecraft:air
fill -42 64 -4958 -35 104 -4951 minecraft:air
fill -34 70 -4998 -27 104 -4991 minecraft:air
fill -34 67 -4990 -27 104 -4983 minecraft:air
fill -34 67 -4982 -27 104 -4975 minecraft:air
fill -34 67 -4974 -27 104 -4967 minecraft:air
fill -34 63 -4966 -27 104 -4959 minecraft:air
fill -34 64 -4958 -27 104 -4951 minecraft:air
fill -26 70 -4998 -19 104 -4991 minecraft:air
fill -26 64 -4990 -19 104 -4983 minecraft:air
fill -26 67 -4982 -19 104 -4975 minecraft:air
fill -26 67 -4974 -19 104 -4967 minecraft:air
fill -26 68 -4966 -19 104 -4959 minecraft:air
fill -26 63 -4958 -19 104 -4951 minecraft:air
fill -18 67 -4998 -11 104 -4991 minecraft:air
fill -18 65 -4990 -11 104 -4983 minecraft:air
fill -18 67 -4982 -11 104 -4975 minecraft:air
fill -18 64 -4974 -11 104 -4967 minecraft:air
fill -18 63 -4966 -11 104 -4959 minecraft:air
fill -18 65 -4958 -11 104 -4951 minecraft:air
# END generated air
place template kitpvp:cobblestone4 -58 57 -4998
# BEGIN generated air
fill -10 66 -4998 -3 104 -4991 minecraft:air
fill -10 64 -4990 -3 104 -4983 minecraft:air
fill -10 67 -4982 -3 104 -4975 minecraft:air
fill -10 69 -4974 -3 104 -4967 minecraft:air
fill -10 70 -4966 -3 104 -4959 minecraft:air
fill -10 65 -4958 -3 104 -4951 minecraft:air
fill -2 67 -4998 5 104 -4991 minecraft:air
fill -2 67 -4990 5 104 -4983 minecraft:air
fill -2 66 -4982 5 104 -4975 minecraft:air
fill -2 69 -4974 5 104 -4967 minecraft:air
fill -2 68 -4966 5 104 -4959 minecraft:air
fill -2 77 -4958 5 104 -4951 minecraft:air
fill 6 67 -4998 13 104 -4991 minecraft:air
fill 6 67 -4990 13 104 -4983 minecraft:air
fill 6 80 -4982 13 104 -4975 minecraft:air
fill 6 77 -4974 13 104 -4967 minecraft:air
fill 6 65 -4966 13 104 -4959 minecraft:air
fill 6 76 -4958 13 104 -4951 minecraft:air
fill 14 74 -4998 21 104 -4991 minecraft:air
fill 14 67 -4990 21 104 -4983 minecraft:air
fill 14 87 -4982 21 104 -4975 minecraft:air
fill 14 78 -4974 21 104 -4967 minecraft:air
fill 14 68 -4966 21 104 -4959 minecraft:air
fill 14 68 -4958 21 104 -4951 minecraft:air
fill 22 78 -4998 29 104 -4991 minecraft:air
fill 22 67 -4990 29 104 -4983 minecraft:air
fill 22 73 -4982 29 104 -4975 minecraft:air
fill 22 70 -4974 29 104 -4967 minecraft:air
fill 22 68 -4966 29 104 -4959 minecraft:air
fill 22 68 -4958 29 104 -4951 minecraft:air
fill 30 74 -4998 37 104 -4991 minecraft:air
fill 30 74 -4990 37 104 -4983 minecraft:air
fill 30 74 -4982 37 104 -4975 minecraft:air
fill 30 74 -4974 37 104 -4967 minecraft:air
fill 30 74 -4966 37 104 -4959 minecraft:air
fill 30 74 -4958 37 104 -4951 minecraft:air
# END generated air
place template kitpvp:cobblestone5 -10 57 -4998
# BEGIN generated air
fill 46 58 -4998 53 104 -4991 minecraft:air
fill 46 58 -4990 53 104 -4983 minecraft:air
fill 46 58 -4982 53 104 -4975 minecraft:air
fill 46 58 -4974 53 104 -4967 minecraft:air
fill 46 58 -4966 53 104 -4959 minecraft:air
fill 46 58 -4958 53 104 -4951 minecraft:air
fill 54 58 -4998 61 104 -4991 minecraft:air
fill 54 58 -4990 61 104 -4983 minecraft:air
fill 54 58 -4982 61 104 -4975 minecraft:air
fill 54 58 -4974 61 104 -4967 minecraft:air
fill 54 58 -4966 61 104 -4959 minecraft:air
fill 54 58 -4958 61 104 -4951 minecraft:air
fill 62 58 -4998 69 104 -4991 minecraft:air
fill 62 58 -4990 69 104 -4983 minecraft:air
fill 62 58 -4982 69 104 -4975 minecraft:air
fill 62 58 -4974 69 104 -4967 minecraft:air
fill 62 58 -4966 69 104 -4959 minecraft:air
fill 62 58 -4958 69 104 -4951 minecraft:air
fill 70 58 -4998 77 104 -4991 minecraft:air
fill 70 58 -4990 77 104 -4983 minecraft:air
fill 70 58 -4982 77 104 -4975 minecraft:air
fill 70 58 -4974 77 104 -4967 minecraft:air
fill 70 58 -4966 77 104 -4959 minecraft:air
fill 70 58 -4958 77 104 -4951 minecraft:air
fill 78 58 -4998 85 104 -4991 minecraft:air
fill 78 58 -4990 85 104 -4983 minecraft:air
fill 78 58 -4982 85 104 -4975 minecraft:air
fill 78 58 -4974 85 104 -4967 minecraft:air
fill 78 58 -4966 85 104 -4959 minecraft:air
fill 78 58 -4958 85 104 -4951 minecraft:air
# END generated air
place template kitpvp:cobblestone6 38 57 -4998
# BEGIN generated air
fill -58 58 -4934 -51 104 -4927 minecraft:air
fill -58 58 -4926 -51 104 -4919 minecraft:air
fill -58 58 -4918 -51 104 -4911 minecraft:air
fill -58 58 -4910 -51 104 -4903 minecraft:air
fill -50 75 -4950 -43 104 -4943 minecraft:air
fill -50 58 -4934 -43 104 -4927 minecraft:air
fill -50 58 -4926 -43 104 -4919 minecraft:air
fill -50 58 -4918 -43 104 -4911 minecraft:air
fill -50 58 -4910 -43 104 -4903 minecraft:air
fill -42 75 -4950 -35 104 -4943 minecraft:air
fill -42 58 -4934 -35 104 -4927 minecraft:air
fill -42 58 -4926 -35 104 -4919 minecraft:air
fill -42 58 -4918 -35 104 -4911 minecraft:air
fill -42 58 -4910 -35 104 -4903 minecraft:air
fill -34 73 -4950 -27 104 -4943 minecraft:air
fill -34 58 -4934 -27 104 -4927 minecraft:air
fill -34 58 -4926 -27 104 -4919 minecraft:air
fill -34 58 -4918 -27 104 -4911 minecraft:air
fill -34 58 -4910 -27 104 -4903 minecraft:air
fill -26 73 -4950 -19 104 -4943 minecraft:air
fill -26 58 -4934 -19 104 -4927 minecraft:air
fill -26 58 -4926 -19 104 -4919 minecraft:air
fill -26 58 -4918 -19 104 -4911 minecraft:air
fill -26 58 -4910 -19 104 -4903 minecraft:air
fill -18 73 -4950 -11 104 -4943 minecraft:air
fill -18 58 -4934 -11 104 -4927 minecraft:air
fill -18 58 -4926 -11 104 -4919 minecraft:air
fill -18 58 -4918 -11 104 -4911 minecraft:air
fill -18 58 -4910 -11 104 -4903 minecraft:air
# END generated air
place template kitpvp:cobblestone7 -58 57 -4950
# BEGIN generated air
fill -10 73 -4950 -3 104 -4943 minecraft:air
fill -10 58 -4934 -3 104 -4927 minecraft:air
fill -10 58 -4926 -3 104 -4919 minecraft:air
fill -10 58 -4918 -3 104 -4911 minecraft:air
fill -10 58 -4910 -3 104 -4903 minecraft:air
fill -2 73 -4950 5 104 -4943 minecraft:air
fill -2 58 -4934 5 104 -4927 minecraft:air
fill -2 58 -4926 5 104 -4919 minecraft:air
fill -2 58 -4918 5 104 -4911 minecraft:air
fill -2 58 -4910 5 104 -4903 minecraft:air
fill 6 73 -4950 13 104 -4943 minecraft:air
fill 6 58 -4934 13 104 -4927 minecraft:air
fill 6 58 -4926 13 104 -4919 minecraft:air
fill 6 58 -4918 13 104 -4911 minecraft:air
fill 6 58 -4910 13 104 -4903 minecraft:air
fill 14 73 -4950 21 104 -4943 minecraft:air
fill 14 58 -4934 21 104 -4927 minecraft:air
fill 14 58 -4926 21 104 -4919 minecraft:air
fill 14 58 -4918 21 104 -4911 minecraft:air
fill 14 58 -4910 21 104 -4903 minecraft:air
fill 22 73 -4950 29 104 -4943 minecraft:air
fill 22 58 -4934 29 104 -4927 minecraft:air
fill 22 58 -4926 29 104 -4919 minecraft:air
fill 22 58 -4918 29 104 -4911 minecraft:air
fill 22 58 -4910 29 104 -4903 minecraft:air
fill 30 75 -4950 37 104 -4943 minecraft:air
fill 30 58 -4934 37 104 -4927 minecraft:air
fill 30 58 -4926 37 104 -4919 minecraft:air
fill 30 58 -4918 37 104 -4911 minecraft:air
fill 30 58 -4910 37 104 -4903 minecraft:air
# END generated air
place template kitpvp:cobblestone8 -10 57 -4950
# BEGIN generated air
fill 38 58 -4934 45 104 -4927 minecraft:air
fill 38 58 -4926 45 104 -4919 minecraft:air
fill 38 58 -4918 45 104 -4911 minecraft:air
fill 38 58 -4910 45 104 -4903 minecraft:air
fill 46 58 -4950 53 104 -4943 minecraft:air
fill 46 58 -4942 53 104 -4935 minecraft:air
fill 46 58 -4934 53 104 -4927 minecraft:air
fill 46 58 -4926 53 104 -4919 minecraft:air
fill 46 58 -4918 53 104 -4911 minecraft:air
fill 46 58 -4910 53 104 -4903 minecraft:air
fill 54 58 -4950 61 104 -4943 minecraft:air
fill 54 58 -4942 61 104 -4935 minecraft:air
fill 54 58 -4934 61 104 -4927 minecraft:air
fill 54 58 -4926 61 104 -4919 minecraft:air
fill 54 58 -4918 61 104 -4911 minecraft:air
fill 54 58 -4910 61 104 -4903 minecraft:air
fill 62 58 -4950 69 104 -4943 minecraft:air
fill 62 58 -4942 69 104 -4935 minecraft:air
fill 62 58 -4934 69 104 -4927 minecraft:air
fill 62 58 -4926 69 104 -4919 minecraft:air
fill 62 58 -4918 69 104 -4911 minecraft:air
fill 62 58 -4910 69 104 -4903 minecraft:air
fill 70 58 -4950 77 104 -4943 minecraft:air
fill 70 58 -4942 77 104 -4935 minecraft:air
fill 70 58 -4934 77 104 -4927 minecraft:air
fill 70 58 -4926 77 104 -4919 minecraft:air
fill 70 58 -4918 77 104 -4911 minecraft:air
fill 70 58 -4910 77 104 -4903 minecraft:air
fill 78 58 -4950 85 104 -4943 minecraft:air
fill 78 58 -4942 85 104 -4935 minecraft:air
fill 78 58 -4934 85 104 -4927 minecraft:air
fill 78 58 -4926 85 104 -4919 minecraft:air
fill 78 58 -4918 85 104 -4911 minecraft:air
fill 78 58 -4910 85 104 -4903 minecraft:air
# END generated air
place template kitpvp:cobblestone9 38 57 -4950
