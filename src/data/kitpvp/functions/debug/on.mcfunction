gamerule sendCommandFeedback true
scoreboard players set #debug kitpvp.game 1

say ===== debug 模式 已开启 =====
tellraw @a [{"text":"[debug] ","color":"light_purple","bold":true},{"text":"已开启，自动结算停用。","color":"white"}]
tellraw @a [{"text":"▶ force_start","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/force_start"},"hoverEvent":{"action":"show_text","contents":"强制开局：只传送已准备的玩家（可单人），debug 关闭前不结算"}}]
tellraw @a [{"text":"▶ play","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/play"},"hoverEvent":{"action":"show_text","contents":"游玩模式（生存模式，参与游戏统计）"}}]
tellraw @a [{"text":"▶ build","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/build"},"hoverEvent":{"action":"show_text","contents":"建造模式（创造模式，退出游戏统计）"}}]
tellraw @a [{"text":"▶ status","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/status"},"hoverEvent":{"action":"show_text","contents":"打印自己的状态"}}]
tellraw @a [{"text":"▶ music","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/music"},"hoverEvent":{"action":"show_text","contents":"点歌"}}]
tellraw @a [{"text":"▶ dummy","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/dummy"},"hoverEvent":{"action":"show_text","contents":[{"text":"附近 3 格生成铁套僵尸（训练假人）","color":"gray"}]}}]
tellraw @a [{"text":"▶ dummy_clear","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/dummy_clear"},"hoverEvent":{"action":"show_text","contents":[{"text":"清掉所有训练假人","color":"gray"}]}}]
tellraw @a [{"text":"▶ notch_mode","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/notch_mode"},"hoverEvent":{"action":"show_text","contents":"Notch 模式：饱和+生命恢复 X 无限（再点一次关闭）"}}]
tellraw @a [{"text":"▶ force_reset","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/force_reset"},"hoverEvent":{"action":"show_text","contents":"重置并回到大厅"}}]
tellraw @a [{"text":"▶ sudden_death","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:game/sudden_death_start"},"hoverEvent":{"action":"show_text","contents":"立刻进入突然死亡"}}]
tellraw @a [{"text":"▶ soul_stone_give","color":"aqua","clickEvent":{"action":"run_command","value":"/execute as @a run function kitpvp:skill/soul/give"},"hoverEvent":{"action":"show_text","contents":"给所有存活玩家发魂石"}}]
tellraw @a [{"text":"▶ suicide","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/suicide"},"hoverEvent":{"action":"show_text","contents":"自杀"}}]
tellraw @a [{"text":"▶ trial","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/trial"},"hoverEvent":{"action":"show_text","contents":"试炼场景：靶场 / 竞技场 I·II·III / 农场 / 收容所 / 村庄 / 洞窟 / 大厅 / 山坳 / 雪原 / 沙漠 / 沉船"}}]
tellraw @s {"text":"▶ 防爆课 · 仅调试","color":"gold","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/cover"},"hoverEvent":{"action":"show_text","contents":"进入七号大厅会清空背包并切到创造模式。请先收好物品。"}}
tellraw @a [{"text":"▶ pve","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/pve"},"hoverEvent":{"action":"show_text","contents":"试炼：尸潮（8 波防守，需先选职业）"}}]
tellraw @a [{"text":"▶ off","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/off"},"hoverEvent":{"action":"show_text","contents":"关闭 debug 模式"}}]
tellraw @s [{"text":"▶ 个性化预览  ","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/custom/personal"}},{"text":"▶ 职业列表配色预览","color":"gold","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/custom/list"}}]
