# 歌曲从最后 20 秒进入。引擎口径：每个 NBS 音 80 分、每刻 +154 分；
# 全曲最后一个音是 3472（277760 分），留 400 刻 = 61600 分 ⇒ 起点 216160 分（第 2702 个音）。
# 快照推到 2701，让首个能响的音是 2702（叶子守卫是 `nbs_rumbling_t=..T-1`，见 music/rumbling/tree/*）
execute as @a run scoreboard players set @s nbs_rumbling 216160
execute as @a run scoreboard players set @s nbs_rumbling_t 2701
# 歌词从第 18 句接上：ev_018 在曲内第 1401 刻（≈70.05 秒），正好是最后 20 秒的第一句
schedule function kitpvp:music/rumbling_lyric/ev_018 1t replace
