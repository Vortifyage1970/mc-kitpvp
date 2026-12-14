# 清 AI slop：玩家可见文案总表

`python tools/text_report.py` 生成。覆盖 tellraw / title·subtitle·actionbar / bossbar name / 物品 Name·Lore / 实体 CustomName。


## 0. 总量

| 项 | 数量 |
|---|---|
| 手写文案行 | 753 |
| 去重文案 | 600 |
| 生成文案行（卡片/HUD 表/歌词） | 1563 |

## 1. 按子系统

| 子系统 | 条数 |
|---|---|
| 技能·soul | 93 |
| kit | 75 |
| 职业列表菜单 | 64 |
| summon | 61 |
| 技能·zhanshishi | 39 |
| 地图 | 35 |
| 技能·tainted_enchanter | 32 |
| 技能·chaos | 26 |
| 对局流程 | 23 |
| 大厅 | 19 |
| 技能·enchanter | 18 |
| 技能·alchemist | 17 |
| 技能·book15 | 17 |
| 技能·chaos_archer | 17 |
| 技能·tainted_fisher | 17 |
| load.mcfunction | 16 |
| 技能·sun | 16 |
| 技能·venus | 16 |
| 技能·chaos_alchemist | 13 |
| 技能·enderman | 13 |
| 技能·tainted_alchemist | 13 |
| 技能·tainted_archer | 10 |
| 技能·bomber | 9 |
| 技能·civil | 8 |
| 技能·pirate | 8 |
| 技能·chaos_arsonist | 6 |
| 技能·earth | 6 |
| 技能·fisher | 6 |
| 技能·assassin | 5 |
| 技能·halley | 5 |
| 技能·li_zhujunze | 5 |
| 技能·mars | 5 |
| 技能·tank | 5 |
| 技能·archer | 4 |
| 技能·li_general | 4 |
| 技能·tainted_farmer | 4 |
| 技能·tainted_tamer | 4 |
| 技能·werewolf | 4 |
| 技能·arsonist | 3 |
| 技能·tainted_bomber | 3 |
| 技能·zhuzhiwu | 3 |
| player | 2 |
| 技能·burger | 2 |
| 技能·tamer | 1 |
| tick | 1 |

## 2. 去重文案（按出现次数）

| 文案 | 次数 | 位置（前 3 处） |
|---|---|---|
| 矿车 +1 | 11 | map/toronto/cart_1.mcfunction:6<br>map/toronto/cart_10.mcfunction:6<br>map/toronto/cart_11.mcfunction:6 |
| 剑 · 附魔等级 0 | 8 | load.mcfunction:741<br>load.mcfunction:747<br>load.mcfunction:753 |
| 护甲 · 附魔等级 0 | 8 | load.mcfunction:789<br>load.mcfunction:795<br>load.mcfunction:801 |
| 抽卡次数 | 8 | skill/tainted_enchanter/hud_show.mcfunction:183<br>skill/tainted_enchanter/hud_show.mcfunction:184<br>skill/tainted_enchanter/hud_show.mcfunction:185 |
| [返回]回到分类列表 | 7 | kit/list/astral.mcfunction:10<br>kit/list/classic.mcfunction:20<br>kit/list/classic_chaos.mcfunction:6 |
| 漂浮陷阱 | 6 | skill/zhanshishi/give_float.mcfunction:2<br>skill/zhanshishi/give_float.mcfunction:3<br>skill/zhanshishi/give_float.mcfunction:4 |
| 爆炸陷阱 | 6 | skill/zhanshishi/give_boom.mcfunction:2<br>skill/zhanshishi/give_boom.mcfunction:3<br>skill/zhanshishi/give_boom.mcfunction:4 |
| 猛毒陷阱 | 6 | skill/zhanshishi/give_poison.mcfunction:2<br>skill/zhanshishi/give_poison.mcfunction:3<br>skill/zhanshishi/give_poison.mcfunction:4 |
| 蠹虫陷阱 | 6 | skill/zhanshishi/give_worm.mcfunction:2<br>skill/zhanshishi/give_worm.mcfunction:3<br>skill/zhanshishi/give_worm.mcfunction:4 |
| 这是个陷阱！ | 6 | skill/zhanshishi/give_hook.mcfunction:2<br>skill/zhanshishi/give_hook.mcfunction:3<br>skill/zhanshishi/give_hook.mcfunction:4 |
| iLsacuL | 4 | skill/soul/li_apply.mcfunction:12<br>summon/earth_ilsacul.mcfunction:2<br>summon/li_pig_copy.mcfunction:2 |
| 暴徒 | 4 | skill/chaos_arsonist/summon_skeleton_fire.mcfunction:2<br>skill/chaos_arsonist/summon_skeleton_tnt.mcfunction:2<br>skill/chaos_arsonist/summon_zombie_baby.mcfunction:3 |
| 这把弓不属于你，已没收 | 4 | skill/archer/steal.mcfunction:4<br>skill/li_general/steal.mcfunction:4<br>skill/sun/steal.mcfunction:4 |
| 领域展开 | 4 | skill/mars/domain_cast.mcfunction:4<br>skill/soul/use_fisher.mcfunction:15<br>skill/tainted_fisher/domain_start.mcfunction:18 |
| □ 紫门 | 3 | game/reset.mcfunction:62<br>skill/enderman/portal_close.mcfunction:12<br>skill/soul/soul_ep_expire.mcfunction:10 |
| □ 红门 | 3 | game/reset.mcfunction:59<br>skill/enderman/portal_close.mcfunction:9<br>skill/soul/soul_ep_expire.mcfunction:7 |
| 农民 | 3 | summon/earth_farmer.mcfunction:2<br>summon/tainted_farmer_stone.mcfunction:2<br>summon/tainted_farmer_wood.mcfunction:2 |
| 召集农民 | 3 | kit/tainted_farmer.mcfunction:21<br>skill/tainted_farmer/rally_do.mcfunction:5<br>skill/tainted_farmer/rally_refill.mcfunction:4 |
| 天堂制造 | 3 | skill/halley/cast.mcfunction:5<br>skill/halley/give_egg.mcfunction:2<br>skill/soul/halley_boom.mcfunction:3 |
| 手炮 | 3 | kit/pirate.mcfunction:18<br>lobby/build_stands.mcfunction:27<br>skill/pirate/give_crossbow.mcfunction:2 |
| 核弹 | 3 | skill/bomber/give_nuke.mcfunction:1<br>summon/bomber_fake.mcfunction:2<br>summon/bomber_nuke.mcfunction:2 |
| 混沌重铸 | 3 | kit/chaos.mcfunction:18<br>skill/chaos/cast_do.mcfunction:5<br>skill/chaos/cast_do.mcfunction:8 |
| 炮台 | 3 | skill/tainted_archer/give_token_turret.mcfunction:1<br>summon/earth_turret.mcfunction:2<br>summon/turret.mcfunction:1 |
| 燃烧瓶 | 3 | kit/arsonist.mcfunction:19<br>lobby/build_stands.mcfunction:23<br>skill/arsonist/give.mcfunction:2 |
| 舔狗不在身边 | 3 | skill/venus/arm_fire.mcfunction:12<br>skill/venus/bomb_fire.mcfunction:15<br>skill/venus/chill_fire.mcfunction:12 |
| 药剂已补满 | 3 | skill/alchemist/refill_full.mcfunction:4<br>skill/chaos_alchemist/refill_full.mcfunction:3<br>skill/tainted_alchemist/refill_full.mcfunction:4 |
| GIANTcontroller | 2 | skill/mars/giant_spawn.mcfunction:2<br>skill/soul/mars_spawn.mcfunction:2 |
| □ 橙门 | 2 | game/reset.mcfunction:53<br>skill/enderman/portal_close.mcfunction:3 |
| □ 蓝门 | 2 | game/reset.mcfunction:56<br>skill/enderman/portal_close.mcfunction:6 |
| 伤害药水 | 2 | skill/soul/potion_roll.mcfunction:36<br>skill/tainted_alchemist/give_hurt.mcfunction:1 |
| 再生药剂 | 2 | skill/alchemist/give_regen.mcfunction:1<br>skill/soul/potion_roll.mcfunction:18 |
| 农民起义领袖 | 2 | summon/soul_farm_leader.mcfunction:2<br>summon/tainted_farmer_leader.mcfunction:2 |
| 凋零药水 | 2 | skill/soul/potion_roll.mcfunction:40<br>skill/tainted_alchemist/give_elixir_wither.mcfunction:1 |
| 剧毒药水 | 2 | skill/soul/potion_roll.mcfunction:38<br>skill/tainted_alchemist/give_elixir_poison.mcfunction:1 |
| 力量药水 | 2 | skill/alchemist/give_elixir_strength.mcfunction:1<br>skill/soul/potion_roll.mcfunction:26 |
| 十连右键：受 20 点伤害连抽十次与单抽共享 10 秒冷却 | 2 | kit/tainted_enchanter.mcfunction:16<br>skill/tainted_enchanter/give_eggs.mcfunction:3 |
| 单抽右键：受 3 点伤害抽一次与十连共享 1 秒冷却 | 2 | kit/tainted_enchanter.mcfunction:15<br>skill/tainted_enchanter/give_eggs.mcfunction:2 |
| 吐根酊 | 2 | skill/chaos_alchemist/give_ipecac.mcfunction:1<br>skill/soul/potion_roll.mcfunction:44 |
| 嗜血狼牙 | 2 | kit/werewolf.mcfunction:17<br>lobby/build_stands.mcfunction:43 |
| 地鸣已停止 | 2 | skill/mars/giant_end.mcfunction:8<br>skill/soul/mars_expire.mcfunction:10 |
| 大炸弹 | 2 | skill/bomber/give_big.mcfunction:1<br>summon/bomber_big.mcfunction:2 |
| 太阳耀斑 | 2 | skill/sun/flare_fire.mcfunction:10<br>skill/sun/give_flare.mcfunction:2 |
| 太阳黑子 | 2 | skill/sun/give_spot.mcfunction:2<br>skill/sun/spot_fire.mcfunction:9 |
| 安乐剂 | 2 | skill/chaos_alchemist/give_elixir_anodyne.mcfunction:1<br>skill/soul/potion_roll.mcfunction:52 |
| 小僵尸 | 2 | summon/earth_grass_pop.mcfunction:4<br>summon/earth_grass_pop.mcfunction:5 |
| 小炸弹 | 2 | skill/bomber/give_small.mcfunction:2<br>summon/bomber_small.mcfunction:2 |
| 小锤40 | 2 | kit/tainted_archer.mcfunction:16<br>lobby/build_stands.mcfunction:47 |
| 已准备 | 2 | lobby/give_items.mcfunction:4<br>lobby/ready_on.mcfunction:7 |
| 开始一场起义 | 2 | kit/tainted_farmer.mcfunction:20<br>skill/tainted_farmer/rise_summon.mcfunction:18 |
| 恶魔形态 | 2 | skill/civil/demon_start.mcfunction:20<br>skill/civil/give_demon_token.mcfunction:1 |
| 抗火药水 | 2 | skill/alchemist/give_elixir_fire_res.mcfunction:1<br>skill/soul/potion_roll.mcfunction:24 |
| 换弹冷却中 | 2 | skill/pirate/reload.mcfunction:2<br>skill/sun/pickup.mcfunction:5 |
| 无量空渔 | 2 | skill/soul/fisher_open.mcfunction:2<br>skill/tainted_fisher/domain_open.mcfunction:2 |
| 术式顺转·「苍」冷却中 | 2 | skill/tainted_fisher/blue_cast.mcfunction:12<br>skill/tainted_fisher/domain_cast.mcfunction:11 |
| 李朱俊泽 | 2 | skill/li_zhujunze/boom5.mcfunction:1<br>skill/li_zhujunze/boom8.mcfunction:1 |
| 板砖哥 | 2 | summon/earth_brick_fire.mcfunction:2<br>summon/earth_brick_knockback.mcfunction:2 |
| 渔夫 | 2 | summon/earth_fisher1.mcfunction:2<br>summon/earth_fisher2.mcfunction:2 |
| 狂战士药水 | 2 | kit/tainted_warrior.mcfunction:17<br>lobby/build_stands.mcfunction:45 |
| 生长激素 | 2 | skill/chaos_alchemist/give_elixir_somatropin.mcfunction:1<br>skill/soul/potion_roll.mcfunction:54 |
| 矿车矿车 | 2 | summon/earth_minecart.mcfunction:9<br>summon/earth_minecart_plain.mcfunction:6 |
| 神龟药水 | 2 | skill/alchemist/give_elixir_turtle.mcfunction:1<br>skill/soul/potion_roll.mcfunction:30 |
| 缓慢药水 | 2 | skill/soul/potion_roll.mcfunction:34<br>skill/tainted_alchemist/give_slow.mcfunction:1 |
| 缓降药水 | 2 | skill/alchemist/give_elixir_slow_fall.mcfunction:1<br>skill/soul/potion_roll.mcfunction:28 |
| 肌肉松弛剂 | 2 | skill/chaos_alchemist/give_relaxant.mcfunction:1<br>skill/soul/potion_roll.mcfunction:46 |
| 肾上腺素 | 2 | skill/chaos_alchemist/give_adrenaline.mcfunction:1<br>skill/soul/potion_roll.mcfunction:48 |
| 舔狗 | 2 | skill/soul/venus_apply.mcfunction:2<br>summon/venus_dog.mcfunction:2 |
| 苯丙胺 | 2 | skill/chaos_alchemist/give_elixir_amphetamine.mcfunction:1<br>skill/soul/potion_roll.mcfunction:50 |
| 虚弱药水 | 2 | skill/soul/potion_roll.mcfunction:32<br>skill/tainted_alchemist/give_weak.mcfunction:1 |
| 补给：大炸弹 +1 | 2 | skill/bomber/refill_big.mcfunction:6<br>skill/tainted_bomber/refill_big.mcfunction:6 |
| 补给：跟踪炸弹 +1 | 2 | skill/bomber/refill_track.mcfunction:6<br>skill/tainted_bomber/refill_track.mcfunction:6 |
| 讲解石 | 2 | skill/earth/explainer_leave.mcfunction:7<br>summon/earth_explainer.mcfunction:5 |
| 跟踪炸弹 | 2 | skill/bomber/give_track.mcfunction:1<br>summon/earth_tracker_bomb.mcfunction:5 |
| 跳跃太高药水 | 2 | skill/soul/potion_roll.mcfunction:42<br>skill/tainted_alchemist/give_elixir_jump.mcfunction:1 |
| 跳跃药剂 | 2 | skill/alchemist/give_jump.mcfunction:1<br>skill/soul/potion_roll.mcfunction:20 |
| 迅捷药剂 | 2 | skill/alchemist/give_speed.mcfunction:1<br>skill/soul/potion_roll.mcfunction:16 |
| 阴兵 | 2 | summon/earth_ghost_minion.mcfunction:2<br>summon/ghost_minion.mcfunction:2 |
| 陷阱虫 | 2 | skill/zhanshishi/trigger_worm.mcfunction:8<br>summon/trap_worm.mcfunction:2 |
| 隐匿药剂 | 2 | skill/alchemist/give_invis.mcfunction:1<br>skill/soul/potion_roll.mcfunction:22 |
| 领域展开冷却中 | 2 | skill/tainted_fisher/blue_cast.mcfunction:11<br>skill/tainted_fisher/domain_cast.mcfunction:10 |
| 默认并不代表着弱小。相反，它们故意使其强大，为了盛宴的传播与喝采。 | 2 | skill/chaos/give_1.mcfunction:1<br>skill/chaos/start.mcfunction:3 |
| +1 燃烧瓶 | 1 | skill/arsonist/give.mcfunction:5 |
| -高温灼烧- | 1 | skill/halley/burn.mcfunction:4 |
| 60 秒 | 1 | skill/civil/demon_start.mcfunction:21 |
| MC石头 | 1 | summon/earth_stone.mcfunction:2 |
| SCANNING | 1 | skill/tainted_enchanter/fx/fx_c_5.mcfunction:2 |
| Sheepass | 1 | summon/earth_sheep.mcfunction:2 |
| [ 初始化我 ]重置自身状态 | 1 | lobby/menu.mcfunction:4 |
| [ 君士坦丁堡 ]被高大围墙围绕的四方城市 | 1 | map/select_menu.mcfunction:7 |
| [ 地球 ]围绕地球的地图 | 1 | map/select_menu.mcfunction:5 |
| [ 多伦多 ]带有矿车交通的现代都市 | 1 | map/select_menu.mcfunction:8 |
| [ 沙漠 ]经典沙漠地图 | 1 | map/select_menu.mcfunction:3 |
| [ 海洋 ]充满水与桥的优美岛屿群 | 1 | map/select_menu.mcfunction:9 |
| [ 矿井 ]逐层深入的地底战场 | 1 | map/select_menu.mcfunction:10 |
| [ 祭坛 ]对称的二元祭祀竞技场 | 1 | map/select_menu.mcfunction:11 |
| [ 豪宅 ]四层高的豪宅地图 | 1 | map/select_menu.mcfunction:6 |
| [ 返回 ]返回主菜单 | 1 | map/select_menu.mcfunction:13 |
| [ 选择地图 ]选择对战地图 | 1 | lobby/menu.mcfunction:3 |
| [ 选择职业 ]查看职业并选择 | 1 | lobby/menu.mcfunction:2 |
| [ 随机 ]随机地图 | 1 | map/select_menu.mcfunction:12 |
| [ 雪原 ]积雪覆盖的雪原地图 | 1 | map/select_menu.mcfunction:4 |
| [僵尸]多一条血条的血牛多一条血条的血牛 | 1 | kit/list/classic.mcfunction:15 |
| [全职业随机]在全部已实装职业里随机一个并直接确认全部已实装职业里随机一个并直接确认 | 1 | kit/list.mcfunction:10 |
| [农夫]收获耕种果实的劳作者收获耕种果实的劳作者 | 1 | kit/list/classic.mcfunction:14 |
| [冥王星]体积微小的遗弃行星化身体积微小的遗弃行星化身 | 1 | kit/list/astral.mcfunction:8 |
| [刺客]高速突进的暗杀者高速突进的暗杀者 | 1 | kit/list/classic.mcfunction:5 |
| [历史]基于历史人物、事件的职业基于历史人物、事件的职业 | 1 | kit/list.mcfunction:9 |
| [史莱姆]灵活跳跃的杂耍者灵活跳跃的杂耍者 | 1 | kit/list/classic.mcfunction:11 |
| [哈雷彗星]号令极速掌控全场的高温彗星化身号令极速掌控全场的高温彗星化身 | 1 | kit/list/astral.mcfunction:6 |
| [地图]已选择：君士坦丁堡 | 1 | map/select_cobblestone.mcfunction:4 |
| [地图]已选择：地球 | 1 | map/select_earth.mcfunction:4 |
| [地图]已选择：多伦多 | 1 | map/select_toronto.mcfunction:4 |
| [地图]已选择：沙漠 | 1 | map/select_desert.mcfunction:4 |
| [地图]已选择：海洋 | 1 | map/select_ocean.mcfunction:4 |
| [地图]已选择：矿井 | 1 | map/select_mineshaft.mcfunction:4 |
| [地图]已选择：祭坛 | 1 | map/select_duality.mcfunction:4 |
| [地图]已选择：竞技场 | 1 | map/select_arena.mcfunction:4 |
| [地图]已选择：西安 | 1 | map/select_xian.mcfunction:4 |
| [地图]已选择：豪宅 | 1 | map/select_mansion.mcfunction:4 |
| [地图]已选择：随机 | 1 | map/select_random.mcfunction:5 |
| [地图]已选择：雪原 | 1 | map/select_snow.mcfunction:4 |
| [地球]围绕地球的职业围绕地球的职业 | 1 | kit/list/astral.mcfunction:5 |
| [坦克]高护甲低速的肉盾高护甲低速的肉盾 | 1 | kit/list/classic.mcfunction:4 |
| [太阳]免疫一切状态效果的恒星化身免疫一切状态效果的恒星化身 | 1 | kit/list/astral.mcfunction:2 |
| [平局]本局无幸存者 | 1 | game/end.mcfunction:40 |
| [幽灵]以速度与隐身周旋的脆弱潜行者以速度与隐身周旋的脆弱潜行者 | 1 | kit/list/classic.mcfunction:7 |
| [弓箭手]远程消耗的射手远程消耗的射手 | 1 | kit/list/classic.mcfunction:3 |
| [战士]铁甲冲锋的正面战士铁甲冲锋的正面战士 | 1 | kit/list/classic.mcfunction:2 |
| [抽象]带有捏他的搞笑职业带有捏他的搞笑职业 | 1 | kit/list.mcfunction:8 |
| [文明小子]惩奸除恶的板砖美猴王惩奸除恶的板砖美猴王 | 1 | kit/list/meme.mcfunction:2 |
| [星象]基于星座、天象的星体化身基于星座、天象的星体化身 | 1 | kit/list.mcfunction:6 |
| [星象随机]只在星象职业里随机一个并直接确认只在星象职业里随机一个并直接确认 | 1 | kit/list/astral.mcfunction:9 |
| [末影人]瞬移作战的突袭刺客瞬移作战的突袭刺客 | 1 | kit/list/classic.mcfunction:10 |
| [李将军]持重弓一箭定胜负的狙击者持重弓一箭定胜负的狙击者 | 1 | kit/list/history.mcfunction:3 |
| [李朱俊泽]围绕李朱俊泽的职业围绕李朱俊泽的职业 | 1 | kit/list/meme.mcfunction:3 |
| [水星]以极速与水流行动的青色行星化身以极速与水流行动的青色行星化身 | 1 | kit/list/astral.mcfunction:3 |
| [汉堡小子]制作汉堡兽摧毁一切之人制作汉堡兽摧毁一切之人 | 1 | kit/list/meme.mcfunction:4 |
| [汉堡小子]汉堡小子蓄力已达秒，汉堡兽即将诞生... | 1 | skill/burger/announce.mcfunction:3 |
| [海盗]依托斧头与手炮的强夺者依托斧头与手炮的强夺者 | 1 | kit/list/classic.mcfunction:9 |
| [淘汰]已死完 | 1 | player/eliminate.mcfunction:25 |
| [混沌弓箭手]倾泻魔法弹药的神射手倾泻魔法弹药的神射手 | 1 | kit/list/classic_chaos.mcfunction:3 |
| [混沌战士]使一切陷入无法挽回的罪人使一切陷入无法挽回的罪人 | 1 | kit/list/classic_chaos.mcfunction:2 |
| [混沌纵火狂]与暴徒共同作恶的乱暴疯子与暴徒共同作恶的乱暴疯子 | 1 | kit/list/classic_chaos.mcfunction:5 |
| [混沌药剂师]用混乱药剂决定战局的化合者用混乱药剂决定战局的化合者 | 1 | kit/list/classic_chaos.mcfunction:4 |
| [渔夫]以三叉戟与水流作战的猎手以三叉戟与水流作战的猎手 | 1 | kit/list/classic.mcfunction:8 |
| [火星]掌控诅咒与混乱的邪恶行星化身掌控诅咒与混乱的邪恶行星化身 | 1 | kit/list/astral.mcfunction:7 |
| [炸弹兵]掌握巧妙爆炸的破坏者掌握巧妙爆炸的破坏者 | 1 | kit/list/classic.mcfunction:17 |
| [烛之武]以辞令退敌的说客以辞令退敌的说客 | 1 | kit/list/history.mcfunction:2 |
| [狼人]永不满足的嗜血追猎者永不满足的嗜血追猎者 | 1 | kit/list/classic.mcfunction:16 |
| [系统]本局已重置，回到主大厅 | 1 | game/reset.mcfunction:83 |
| [纵火狂]把战场烧成灰烬的纵火者把战场烧成灰烬的纵火者 | 1 | kit/list/classic.mcfunction:6 |
| [经典（混沌）]拥抱混沌后的混乱职业拥抱混沌后的混乱职业 | 1 | kit/list.mcfunction:5 |
| [经典（表）]简单而经典的标准职业简单而经典的标准职业 | 1 | kit/list.mcfunction:3 |
| [经典（里）]堕化后获得强大能力的黑暗职业堕化后获得强大能力的黑暗职业 | 1 | kit/list.mcfunction:4 |
| [结束]本局被管理员终止 | 1 | game/end.mcfunction:41 |
| [职业职业]参考明日方舟，带有独特机制的职业参考明日方舟，带有独特机制的职业 | 1 | kit/list.mcfunction:7 |
| [胜利]赢了！ | 1 | game/end.mcfunction:18 |
| [药剂师]用多种药水强化自身的酿造者用多种药水强化自身的酿造者 | 1 | kit/list/classic.mcfunction:13 |
| [表职业随机]只在经典（表）职业里随机一个并直接确认只在经典（表）职业里随机一个并直接确认 | 1 | kit/list/classic.mcfunction:19 |
| [警告]iLsacuL / 狼 未能完全清除，请检查未加载区块 | 1 | game/li_purge_verify.mcfunction:8 |
| [返回]回到大厅菜单 | 1 | kit/list.mcfunction:11 |
| [里·农夫]让耕作化作暴动的起义者让耕作化作暴动的起义者 | 1 | kit/list/classic_tainted.mcfunction:12 |
| [里·史莱姆]把跳跃蓄成一发火箭的弹跳者把跳跃蓄成一发火箭的弹跳者 | 1 | kit/list/classic_tainted.mcfunction:9 |
| [里·坦克]用荆棘反弹伤害的致命肉盾用荆棘反弹伤害的致命肉盾 | 1 | kit/list/classic_tainted.mcfunction:4 |
| [里·幽灵]失明但强大的怨念化身失明但强大的怨念化身 | 1 | kit/list/classic_tainted.mcfunction:6 |
| [里·弓箭手]建立炮台摧毁敌人的射手工程师建立炮台摧毁敌人的射手工程师 | 1 | kit/list/classic_tainted.mcfunction:3 |
| [里·战士]签订恶魔契约的狂暴战士签订恶魔契约的狂暴战士 | 1 | kit/list/classic_tainted.mcfunction:2 |
| [里·末影人]在墙与墙之间开洞的传送者在墙与墙之间开洞的传送者 | 1 | kit/list/classic_tainted.mcfunction:11 |
| [里·渔夫]用术式和领域掌控全场的水中猎手用术式和领域掌控全场的水中猎手 | 1 | kit/list/classic_tainted.mcfunction:7 |
| [里·炸弹兵]狂轰滥炸敌人的疯狂者狂轰滥炸敌人的疯狂者 | 1 | kit/list/classic_tainted.mcfunction:10 |
| [里·纵火狂]将敌人无情点燃的消耗狂徒将敌人无情点燃的消耗狂徒 | 1 | kit/list/classic_tainted.mcfunction:5 |
| [里·药剂师]用多种药水削弱对手的投毒者用多种药水削弱对手的投毒者 | 1 | kit/list/classic_tainted.mcfunction:14 |
| [里·附魔师]用抽卡变强的癫狂赌徒用抽卡变强的癫狂赌徒 | 1 | kit/list/classic_tainted.mcfunction:13 |
| [里·驯兽师]驱使亡灵与魔物作战的召唤者驱使亡灵与魔物作战的召唤者 | 1 | kit/list/classic_tainted.mcfunction:8 |
| [里职业随机]只在经典（里）职业里随机一个并直接确认只在经典（里）职业里随机一个并直接确认 | 1 | kit/list/classic_tainted.mcfunction:15 |
| [金星]带着舔狗作战的灼热行星化身带着舔狗作战的灼热行星化身 | 1 | kit/list/astral.mcfunction:4 |
| [附魔]剑 · 亡灵杀手级 | 1 | skill/enchanter/apply_sword_smite.mcfunction:24 |
| [附魔]剑 · 击退级 | 1 | skill/enchanter/apply_sword_knockback.mcfunction:24 |
| [附魔]剑 · 横扫之刃级 | 1 | skill/enchanter/apply_sword_sweeping.mcfunction:24 |
| [附魔]剑 · 火焰附加级 | 1 | skill/enchanter/apply_sword_fire_aspect.mcfunction:24 |
| [附魔]剑 · 锋利级 | 1 | skill/enchanter/apply_sword_sharpness.mcfunction:24 |
| [附魔]护甲 · 保护级 | 1 | skill/enchanter/en_protection.mcfunction:33 |
| [附魔]护甲 · 冰霜行者级 | 1 | skill/enchanter/en_frost_walker.mcfunction:33 |
| [附魔]护甲 · 弹射保护级 | 1 | skill/enchanter/en_projectile_protection.mcfunction:33 |
| [附魔]护甲 · 摔落保护级 | 1 | skill/enchanter/en_feather_falling.mcfunction:33 |
| [附魔]护甲 · 水下呼吸级 | 1 | skill/enchanter/en_respiration.mcfunction:33 |
| [附魔]护甲 · 水下速掘级 | 1 | skill/enchanter/en_aqua_affinity.mcfunction:22 |
| [附魔]护甲 · 深海探索者级 | 1 | skill/enchanter/en_depth_strider.mcfunction:33 |
| [附魔]护甲 · 火焰保护级 | 1 | skill/enchanter/en_fire_protection.mcfunction:33 |
| [附魔]护甲 · 灵魂疾行级 | 1 | skill/enchanter/en_soul_speed.mcfunction:33 |
| [附魔]护甲 · 爆炸保护级 | 1 | skill/enchanter/en_blast_protection.mcfunction:33 |
| [附魔]护甲 · 荆棘级 | 1 | skill/enchanter/en_thorns.mcfunction:33 |
| [附魔]护甲 · 迅捷潜行级 | 1 | skill/enchanter/en_swift_sneak.mcfunction:24 |
| [附魔师]以知识不断成长的求道者以知识不断成长的求道者 | 1 | kit/list/classic.mcfunction:18 |
| [陷阱师]用陷阱协助作战的阴险者用陷阱协助作战的阴险者 | 1 | kit/list/operator.mcfunction:2 |
| [驯兽师]围绕动物的角色围绕动物的角色 | 1 | kit/list/classic.mcfunction:12 |
| iLsacuL 已出现 | 1 | skill/li_zhujunze/cast.mcfunction:7 |
| iLsacuLiLsacuL | 1 | skill/li_zhujunze/give_egg.mcfunction:2 |
| “......我们的情人 / 不过是随便借个名字 / 用幻想吹出的肥皂泡！” | 1 | skill/book15/poem_10.mcfunction:2 |
| “......语倾三峡水，目视十行书。” | 1 | skill/book15/poem_3.mcfunction:2 |
| “万古到头归一死，醉乡葬地有高原......” | 1 | skill/book15/poem_5.mcfunction:2 |
| “从一颗沙粒中见世界 / 于一朵鲜花上见天堂 / 你的掌心握住无限 / 永恒不过刹那之间...。” | 1 | skill/book15/poem_12.mcfunction:2 |
| “在苦涩悲伤中 / 我诅咒我的星辰 / 是它使我的爱恋如此崇高......而我却如此低贱。” | 1 | skill/book15/poem_13.mcfunction:2 |
| “天空是我翅膀下的湖 / 我航行着 / 在银河霞光里挣出一条澄澈的路 / 增添动力的是寒素的片帆 / 照临虚空的是仅煴熜的蜡烛......” | 1 | skill/book15/poem_9.mcfunction:2 |
| “寻浊酒，试吟篇。避人鸥鹭更翩翩......五更犹作钱塘梦，睡觉方知过眼前。‌‌” | 1 | skill/book15/poem_8.mcfunction:2 |
| “岐王宅里寻常见，崔九堂前几度闻......正是江南好风景，落花时节又逢君。” | 1 | skill/book15/poem_7.mcfunction:2 |
| “我们无法理解 / 我们无法交流 / 我们是两道波频完全相异的电波......” | 1 | skill/book15/poem_16.mcfunction:2 |
| “我没有名字 / 我不过才两天大......” | 1 | skill/book15/poem_11.mcfunction:2 |
| “我的学生们还在看着我呢，再让我耍会帅吧” | 1 | skill/chaos/give_15.mcfunction:1 |
| “日高犹掩水窗眠，枕簟清凉八月天。泊处或依沽酒店......宿时多伴钓鱼船。” | 1 | skill/book15/poem_1.mcfunction:2 |
| “昨夜月明天似水，今晨月落水如天......天长水远人何处，芦苇萧萧一抹烟。” | 1 | skill/book15/poem_4.mcfunction:2 |
| “生年何时始？怀愁即俟死！念此自感伤......泣下不能已。” | 1 | skill/book15/poem_15.mcfunction:2 |
| “莫对月明思往事，也知消减年年。无端鹤唳一声传......西风吹只影，刚是早秋天。” | 1 | skill/book15/poem_6.mcfunction:2 |
| “让火焰烬化一切！” | 1 | skill/chaos/give_11.mcfunction:1 |
| “退身江海应无用，忧国朝廷自有贤......且向钱唐湖上去，冷吟闲醉二三年。” | 1 | skill/book15/poem_2.mcfunction:2 |
| ── 分类 ── | 1 | kit/list.mcfunction:2 |
| ═══ 历史 ═══ | 1 | kit/list/history.mcfunction:1 |
| ═══ 抽象 ═══ | 1 | kit/list/meme.mcfunction:1 |
| ═══ 星象 ═══ | 1 | kit/list/astral.mcfunction:1 |
| ═══ 经典（混沌） ═══ | 1 | kit/list/classic_chaos.mcfunction:1 |
| ═══ 经典（表） ═══ | 1 | kit/list/classic.mcfunction:1 |
| ═══ 经典（里） ═══ | 1 | kit/list/classic_tainted.mcfunction:1 |
| ═══ 职业职业 ═══ | 1 | kit/list/operator.mcfunction:1 |
| ═══════ 职业战争 ═══════ | 1 | lobby/menu.mcfunction:1 |
| ═══════ 选择地图 ═══════ | 1 | map/select_menu.mcfunction:2 |
| ═══════ 选择职业 ═══════ | 1 | kit/list.mcfunction:1 |
| ■ 橙门 | 1 | skill/enderman/portal_place.mcfunction:44 |
| ■ 紫门 | 1 | skill/enderman/portal_place.mcfunction:53 |
| ■ 红门 | 1 | skill/enderman/portal_place.mcfunction:50 |
| ■ 蓝门 | 1 | skill/enderman/portal_place.mcfunction:47 |
| ◆ 蓄力 +0.05 点（剑与甲） | 1 | skill/tainted_enchanter/pull_charge.mcfunction:9 |
| ◆ 蓄力 +0.1 点（剑与甲） | 1 | skill/tainted_enchanter/pull_charge.mcfunction:12 |
| ◆ 蓄力 +0.15 点（剑与甲） | 1 | skill/tainted_enchanter/pull_charge.mcfunction:15 |
| ◆ 蓄力 +0.2 点（剑与甲） | 1 | skill/tainted_enchanter/pull_charge.mcfunction:18 |
| ★★ 伤害吸收 20 点（20 秒） | 1 | skill/tainted_enchanter/pull_4absorb.mcfunction:3 |
| ★★ 召唤宇航员 | 1 | skill/tainted_enchanter/pull_4astro.mcfunction:4 |
| ★★ 召唤护林员 | 1 | skill/tainted_enchanter/pull_4forester.mcfunction:4 |
| ★★ 召唤阴兵 | 1 | skill/tainted_enchanter/pull_4ghost.mcfunction:4 |
| ★★ 随机魂石（看背包） | 1 | skill/tainted_enchanter/pull_4soul.mcfunction:3 |
| ★★★ 坐杀博徒 | 1 | skill/tainted_enchanter/pull_jackpot.mcfunction:9 |
| ★★★ 开 奖 ★★★ | 1 | skill/tainted_enchanter/fx/fx_a_13.mcfunction:2 |
| ★★★ 续时 60 秒 | 1 | skill/tainted_enchanter/pull_jackpot.mcfunction:7 |
| 《神学大全》主手：-35% 移速、+1 攻击力、生命恢复 I副手：-10% 移速（升级速度减半）持有以成长，靠近其他人以增加升级速度 | 1 | kit/enchanter.mcfunction:17 |
| 《神学大全》求道者以为知识永远是祝福。实际上，他们只是会将诅咒化作力量，无论代价。 | 1 | skill/chaos/give_22.mcfunction:1 |
| 三叉戟未离场 | 1 | skill/fisher/fire.mcfunction:4 |
| 下 注… | 1 | skill/tainted_enchanter/fx/fx_d_6.mcfunction:2 |
| 中毒箭 | 1 | skill/chaos_archer/arrow.mcfunction:28 |
| 临时强化已结束 | 1 | skill/tainted_enchanter/tmp_expire.mcfunction:5 |
| 举盾举盾 | 1 | skill/tank/give_egg.mcfunction:2 |
| 举盾冷却中 | 1 | skill/tank/cast.mcfunction:5 |
| 举盾已就绪 | 1 | skill/tank/handout.mcfunction:6 |
| 举盾：获得 15 秒护盾 | 1 | skill/tank/fire.mcfunction:10 |
| 他们最先习惯了世界的变革。毕竟予取予求者不用思考来处，只须打开来路。 | 1 | skill/chaos/give_7.mcfunction:1 |
| 他早已死过一次，所以现在只是重复动作。 | 1 | skill/chaos/give_17.mcfunction:1 |
| 伊戈尔·谢尔盖耶维奇·波波夫 | 1 | summon/earth_leaker.mcfunction:7 |
| 传送枪 | 1 | kit/tainted_enderman.mcfunction:15 |
| 传送枪装填中 | 1 | skill/enderman/kit_use.mcfunction:3 |
| 伤害箭 | 1 | skill/chaos_archer/arrow.mcfunction:26 |
| 伤害药水：瞬间伤害 II | 1 | skill/tainted_alchemist/fire_hurt.mcfunction:3 |
| 位相 | 1 | skill/tainted_fisher/blue_start.mcfunction:14 |
| 低调的黑客有多可怕 | 1 | summon/earth_hacker_death.mcfunction:3 |
| 你已有三叉戟 | 1 | skill/fisher/fire.mcfunction:2 |
| 你死完了！ | 1 | player/eliminate.mcfunction:22 |
| 你还没有选择职业，无法准备。 | 1 | lobby/ready_toggle.mcfunction:8 |
| 信号恢复 | 1 | skill/sun/flare_end.mcfunction:4 |
| 假核弹 | 1 | skill/bomber/give_fake.mcfunction:1 |
| 僵尸魂石 | 1 | skill/soul/give.mcfunction:25 |
| 光灵箭 | 1 | skill/chaos_archer/arrow.mcfunction:23 |
| 内卫烟火之心 | 1 | summon/earth_dominion.mcfunction:5 |
| 再生药水：生命恢复 II（15 秒） | 1 | skill/alchemist/fire_regen.mcfunction:3 |
| 农夫魂石 | 1 | skill/soul/give.mcfunction:35 |
| 农夫魂石·起义 | 1 | skill/soul/use_farm.mcfunction:20 |
| 冥王星 | 1 | summon/pluto_parrot.mcfunction:2 |
| 准备 | 1 | lobby/give_items.mcfunction:5 |
| 凋零箭 | 1 | skill/chaos_archer/arrow.mcfunction:19 |
| 凋零药水：凋零 III（30 秒） | 1 | skill/tainted_alchemist/elixir_fire_wither.mcfunction:3 |
| 制冷模块 | 1 | skill/venus/give_chill.mcfunction:1 |
| 制冷模块冷却中 | 1 | skill/venus/chill_cast.mcfunction:8 |
| 制冷模块已就绪 | 1 | skill/venus/give_chill.mcfunction:2 |
| 制冷模块：冷气 10 秒 | 1 | skill/venus/chill_fire.mcfunction:10 |
| 刺客魂石 | 1 | skill/soul/give.mcfunction:21 |
| 剑升到级（拿剑时补附魔） | 1 | skill/enchanter/sw_queue.mcfunction:8 |
| 剑附魔已排队：把金剑拿在手上会自动附上 | 1 | skill/book15/roll_sword.mcfunction:3 |
| 剧毒药水：剧毒 I（70 秒） | 1 | skill/tainted_alchemist/elixir_fire_poison.mcfunction:3 |
| 力量箭 | 1 | skill/chaos_archer/arrow.mcfunction:27 |
| 力量药水：40 秒 | 1 | skill/alchemist/elixir_strength.mcfunction:3 |
| 反胃箭 | 1 | skill/chaos_archer/arrow.mcfunction:21 |
| 发射器 | 1 | summon/earth_dispenser.mcfunction:2 |
| 口水 | 1 | skill/civil/give_spit.mcfunction:1 |
| 只剩未准备 | 1 | lobby/ready_check.mcfunction:6 |
| 召唤完成（35 秒后补充整组） | 1 | skill/tainted_tamer/start_cd1.mcfunction:7 |
| 召唤完成（60 秒后补充整组） | 1 | skill/tainted_tamer/start_cd2.mcfunction:8 |
| 召唤暴徒 | 1 | skill/chaos_arsonist/give_egg.mcfunction:3 |
| 召唤生灵 | 1 | skill/earth/give_egg.mcfunction:2 |
| 召唤蛋已补充 | 1 | skill/tainted_tamer/restock1.mcfunction:3 |
| 召集农民已就绪 | 1 | skill/tainted_farmer/rally_refill.mcfunction:5 |
| 可疑草丛 | 1 | summon/earth_grass.mcfunction:2 |
| 史莱姆魂石 | 1 | skill/soul/give.mcfunction:33 |
| 右键「药剂」投出三瓶之一，冷却 50 秒后补满；「秘药」每条命一次 | 1 | kit/tainted_alchemist.mcfunction:22 |
| 右键钓竿准备 | 1 | lobby/enter.mcfunction:16 |
| 叶卡捷琳娜·德米特里耶夫娜·库兹涅佐娃 | 1 | summon/earth_leaker.mcfunction:6 |
| 吐根酊：抗性 III / 挖掘疲劳 VII / 中毒（20/20/40 秒） | 1 | skill/chaos_alchemist/fire_ipecac.mcfunction:3 |
| 哈雷彗星魂石 | 1 | skill/soul/give.mcfunction:38 |
| 嗅闻 | 1 | skill/werewolf/give_egg.mcfunction:2 |
| 嗅闻：5 秒速度 I，猎物全体发光 | 1 | skill/werewolf/fire.mcfunction:8 |
| 嗜血狼牙离群者而不是害群之马。这是他们回归的唯一机会。 | 1 | skill/chaos/give_13.mcfunction:1 |
| 地 鸣 | 1 | skill/mars/domain_cast.mcfunction:5 |
| 地球魂石 | 1 | skill/soul/give.mcfunction:26 |
| 地鸣地鸣一次性：召唤巨人。 | 1 | kit/mars.mcfunction:18 |
| 坐杀博徒 已收束 | 1 | skill/tainted_enchanter/end.mcfunction:1 |
| 坦克魂石坦克魂石 | 1 | skill/soul/give.mcfunction:20 |
| 夜视箭 | 1 | skill/chaos_archer/arrow.mcfunction:14 |
| 大 当 ？！ | 1 | skill/tainted_enchanter/fx/fx_d_14.mcfunction:2 |
| 大厅剑 | 1 | lobby/give_items.mcfunction:7 |
| 大型手炮 | 1 | skill/soul/use_pirate.mcfunction:9 |
| 大型手炮“人人为我......后半句怎么说来着？” | 1 | skill/chaos/give_10.mcfunction:1 |
| 大型手炮已消失 | 1 | skill/soul/pirate_expire.mcfunction:8 |
| 大将军不想成为那个身份的他令人失望。他的扮演者们是跳梁小丑，从来不懂真正的尊严。 | 1 | skill/chaos/give_20.mcfunction:1 |
| 太远了，20 格内无可开门墙面 | 1 | skill/enderman/portal_ray.mcfunction:47 |
| 太阳的弓已归还 | 1 | skill/sun/return.mcfunction:6 |
| 太阳耀斑冷却中 | 1 | skill/sun/flare_cast.mcfunction:6 |
| 太阳耀斑已就绪 | 1 | skill/sun/refill_give_flare.mcfunction:3 |
| 太阳魂石 | 1 | skill/soul/give.mcfunction:29 |
| 太阳黑子冷却中 | 1 | skill/sun/spot_cast.mcfunction:6 |
| 太阳黑子已就绪 | 1 | skill/sun/refill_give_spot.mcfunction:3 |
| 太阳黑子：40 秒冷却 | 1 | skill/sun/spot_fire.mcfunction:12 |
| 太阳黑子：失明 10 秒 | 1 | skill/sun/spot_hit.mcfunction:4 |
| 它们一致认为它会使仪式变得无趣。沥沥流出的鲜血是它最后无力的辩驳。 | 1 | skill/chaos/give_16.mcfunction:1 |
| 它每天都在升起，没有人问过它是否愿意。 | 1 | skill/chaos/give_8.mcfunction:1 |
| 宇航员 | 1 | summon/earth_astronaut.mcfunction:2 |
| 安乐剂：力量 II 20 秒 / 凋零 II / 失明 15 秒 | 1 | skill/chaos_alchemist/elixir_fire_anodyne.mcfunction:3 |
| 安德烈·尼古拉耶维奇·索科洛夫 | 1 | summon/earth_leaker.mcfunction:5 |
| 寻戟 | 1 | skill/fisher/give_egg.mcfunction:2 |
| 寻戟冷却中 | 1 | skill/fisher/cast.mcfunction:5 |
| 寻戟已就绪 | 1 | skill/fisher/handout.mcfunction:6 |
| 寻戟（冷却 30 秒） | 1 | skill/fisher/refill.mcfunction:6 |
| 小刀 | 1 | kit/li_general.mcfunction:12 |
| 小锤40“Build them up, break them down.” | 1 | skill/chaos/give_12.mcfunction:1 |
| 已取消准备 | 1 | lobby/ready_off.mcfunction:7 |
| 已选择僵尸 | 1 | kit/zombie.mcfunction:20 |
| 已选择农夫 | 1 | kit/farmer.mcfunction:18 |
| 已选择冥王星 | 1 | kit/pluto.mcfunction:23 |
| 已选择刺客 | 1 | kit/assassin.mcfunction:21 |
| 已选择史莱姆 | 1 | kit/slime.mcfunction:19 |
| 已选择哈雷彗星 | 1 | kit/halley.mcfunction:30 |
| 已选择地球 | 1 | kit/earth.mcfunction:24 |
| 已选择坦克 | 1 | kit/tank.mcfunction:24 |
| 已选择太阳 | 1 | kit/sun.mcfunction:26 |
| 已选择幽灵 | 1 | kit/ghost.mcfunction:16 |
| 已选择弓箭手 | 1 | kit/archer.mcfunction:19 |
| 已选择战士 | 1 | kit/warrior.mcfunction:19 |
| 已选择文明小子 | 1 | kit/civil.mcfunction:32 |
| 已选择末影人 | 1 | kit/enderman.mcfunction:19 |
| 已选择李将军 | 1 | kit/li_general.mcfunction:20 |
| 已选择李朱俊泽 | 1 | kit/li_zhujunze.mcfunction:20 |
| 已选择水星 | 1 | kit/mercury.mcfunction:26 |
| 已选择汉堡小子 | 1 | kit/burger.mcfunction:22 |
| 已选择海盗 | 1 | kit/pirate.mcfunction:26 |
| 已选择混沌弓箭手 | 1 | kit/chaos_archer.mcfunction:21 |
| 已选择混沌战士 | 1 | kit/chaos.mcfunction:19 |
| 已选择混沌纵火狂 | 1 | kit/chaos_arsonist.mcfunction:24 |
| 已选择混沌药剂师 | 1 | kit/chaos_alchemist.mcfunction:21 |
| 已选择渔夫 | 1 | kit/fisher.mcfunction:21 |
| 已选择火星 | 1 | kit/mars.mcfunction:21 |
| 已选择炸弹兵 | 1 | kit/bomber.mcfunction:32 |
| 已选择烛之武 | 1 | kit/zhuzhiwu.mcfunction:27 |
| 已选择狼人 | 1 | kit/werewolf.mcfunction:24 |
| 已选择纵火狂 | 1 | kit/arsonist.mcfunction:20 |
| 已选择药剂师 | 1 | kit/alchemist.mcfunction:21 |
| 已选择里·农夫 | 1 | kit/tainted_farmer.mcfunction:25 |
| 已选择里·史莱姆 | 1 | kit/tainted_slime.mcfunction:19 |
| 已选择里·坦克 | 1 | kit/tainted_tank.mcfunction:21 |
| 已选择里·幽灵 | 1 | kit/tainted_ghost.mcfunction:19 |
| 已选择里·弓箭手 | 1 | kit/tainted_archer.mcfunction:33 |
| 已选择里·战士 | 1 | kit/tainted_warrior.mcfunction:19 |
| 已选择里·末影人 | 1 | kit/tainted_enderman.mcfunction:21 |
| 已选择里·渔夫 | 1 | kit/tainted_fisher.mcfunction:24 |
| 已选择里·炸弹兵 | 1 | kit/tainted_bomber.mcfunction:27 |
| 已选择里·纵火狂 | 1 | kit/tainted_arsonist.mcfunction:20 |
| 已选择里·药剂师 | 1 | kit/tainted_alchemist.mcfunction:21 |
| 已选择里·附魔师 | 1 | kit/tainted_enchanter.mcfunction:53 |
| 已选择里·驯兽师 | 1 | kit/tainted_tamer.mcfunction:23 |
| 已选择金星 | 1 | kit/venus.mcfunction:38 |
| 已选择附魔师 | 1 | kit/enchanter.mcfunction:41 |
| 已选择陷阱师 | 1 | kit/zhanshishi.mcfunction:38 |
| 已选择驯兽师 | 1 | kit/tamer.mcfunction:37 |
| 已重置 | 1 | lobby/reset_self.mcfunction:4 |
| 幽灵魂石 | 1 | skill/soul/give.mcfunction:22 |
| 弓箭手的弓已归还 | 1 | skill/archer/return.mcfunction:6 |
| 弓箭手魂石 | 1 | skill/soul/give.mcfunction:19 |
| 恢复箭 | 1 | skill/chaos_archer/arrow.mcfunction:29 |
| 恶魔口水 | 1 | skill/civil/give_demon_spit.mcfunction:1 |
| 恶魔形态冷却中 | 1 | skill/civil/demon_cast.mcfunction:7 |
| 恶魔形态结束 | 1 | skill/civil/demon_end.mcfunction:17 |
| 战士魂石 | 1 | skill/soul/give.mcfunction:18 |
| 手炮已射击，换弹冷却 30 秒 | 1 | skill/pirate/fire.mcfunction:6 |
| 手炮已装填 | 1 | skill/pirate/reload.mcfunction:7 |
| 手炮换弹已就绪 | 1 | tick/life.mcfunction:7 |
| 打火石 | 1 | kit/chaos_arsonist.mcfunction:16 |
| 扰动者 | 1 | summon/earth_disruptor.mcfunction:2 |
| 技能已就绪 | 1 | skill/tainted_fisher/handout.mcfunction:8 |
| 抗性箭 | 1 | skill/chaos_archer/arrow.mcfunction:17 |
| 抗火药水：3 分钟 | 1 | skill/alchemist/elixir_fire_res.mcfunction:3 |
| 护林员 | 1 | summon/earth_forester.mcfunction:2 |
| 护盾已消失 | 1 | skill/tank/expire.mcfunction:5 |
| 抽卡中 | 1 | skill/tainted_enchanter/fx/fx_a_5.mcfunction:2 |
| 捡走了太阳的弓，30 秒后归还 | 1 | skill/sun/steal.mcfunction:7 |
| 捡走了弓箭手的弓，30 秒后归还 | 1 | skill/archer/steal.mcfunction:7 |
| 捡走了李将军的 AWP，30 秒后归还 | 1 | skill/li_general/steal.mcfunction:7 |
| 捡走了海盗的手炮，30 秒后归还 | 1 | skill/pirate/steal.mcfunction:7 |
| 捡走了里·弓箭手的弓，30 秒后归还 | 1 | skill/tainted_archer/steal_bow.mcfunction:7 |
| 换弹完成 | 1 | skill/pirate/reload.mcfunction:11 |
| 换弹完成：14 支箭 | 1 | skill/archer/refill.mcfunction:8 |
| 换弹完成：2 支箭 | 1 | skill/li_general/refill.mcfunction:8 |
| 换弹完成：4 支箭 | 1 | skill/tainted_archer/refill_bow.mcfunction:8 |
| 斧头哥 | 1 | summon/earth_axe.mcfunction:2 |
| 无数悲叹的灵魂徘徊在其掌心。无法带来乐趣之人会被回收。 | 1 | skill/chaos/give_18.mcfunction:1 |
| 无量空渔已收束 | 1 | skill/tainted_fisher/domain_end.mcfunction:4 |
| 无量空渔已收束：虚弱 I + 缓慢 II 60 秒 | 1 | skill/tainted_fisher/domain_end.mcfunction:11 |
| 日冕物质抛射：换弹完成 3 支箭 | 1 | skill/sun/refill.mcfunction:8 |
| 智慧之瞳 | 1 | skill/tainted_fisher/cang_tick.mcfunction:4 |
| 末影之珠 +1 | 1 | skill/enderman/give.mcfunction:6 |
| 末影之珠已投出 | 1 | skill/enderman/fire.mcfunction:3 |
| 末影人魂石 | 1 | skill/soul/give.mcfunction:32 |
| 本次事故责任人是 | 1 | skill/earth/leaker_report.mcfunction:2 |
| 术式顺转·「苍」 | 1 | skill/tainted_fisher/give_blue.mcfunction:2 |
| 术式顺转·「苍」：冷却 45 秒 | 1 | skill/tainted_fisher/cang_release.mcfunction:16 |
| 术式顺转「苍」 | 1 | skill/tainted_fisher/cang_release.mcfunction:3 |
| 权柄。别无所需。 | 1 | skill/chaos/give_9.mcfunction:1 |
| 李将军的 AWP 已归还 | 1 | skill/li_general/return.mcfunction:6 |
| 李朱俊泽魂石 | 1 | skill/soul/give.mcfunction:27 |
| 核弹将在5秒后爆炸 | 1 | summon/bomber_nuke_warn.mcfunction:2 |
| 正在高奏Queen的MVP凯歌：ISOxo - 非人类 | 1 | game/end.mcfunction:22 |
| 正在高奏Vortifyage1970的MVP凯歌：上海アリス幻楽団 - 伊弉諾物質 | 1 | game/end.mcfunction:26 |
| 正在高奏X__Aether的MVP凯歌：ISOxo - 非人类（StatTrak™） | 1 | game/end.mcfunction:30 |
| 正在高奏的MVP凯歌：Laura Shigihara - Winning | 1 | game/end.mcfunction:37 |
| 武装模块 | 1 | skill/venus/give_arm.mcfunction:1 |
| 武装模块冷却中 | 1 | skill/venus/arm_cast.mcfunction:7 |
| 武装模块已就绪 | 1 | skill/venus/give_arm.mcfunction:2 |
| 武装模块：20 秒 | 1 | skill/venus/arm_fire.mcfunction:10 |
| 水 晶 共 鸣 | 1 | skill/tainted_enchanter/fx/fx_b_10.mcfunction:2 |
| 水星 | 1 | summon/earth_mercury.mcfunction:2 |
| 水星剑以为速度可以逃离一切的它没有注意到插入心脏的熟悉利刃。 | 1 | skill/chaos/give_4.mcfunction:1 |
| 水星魂石 | 1 | skill/soul/give.mcfunction:30 |
| 汉堡兽 | 1 | summon/burger_beast.mcfunction:6 |
| 汉堡兽降临！ | 1 | skill/burger/summon.mcfunction:2 |
| 治疗箭 | 1 | skill/chaos_archer/arrow.mcfunction:25 |
| 海盗的手炮已归还 | 1 | skill/pirate/return.mcfunction:6 |
| 海盗魂石 | 1 | skill/soul/give.mcfunction:23 |
| 淳朴的他们大多不理解现状。但当那长度与他们不相称的兵器飞回时，他们都熟习地接在手中。 | 1 | skill/chaos/give_14.mcfunction:1 |
| 混乱与癫狂支配着他们，意味着他们绝对无法想象真正的混沌。 | 1 | skill/chaos/give_5.mcfunction:1 |
| 混沌重铸冷却中 | 1 | skill/chaos/cast.mcfunction:5 |
| 渔夫魂石 | 1 | skill/soul/give.mcfunction:24 |
| 温度升高...... | 1 | skill/halley/heat_warn.mcfunction:5 |
| 游戏开始 | 1 | game/start_impl.mcfunction:63 |
| 游戏结束 | 1 | game/end.mcfunction:16 |
| 滑冰者蓝色的生鱼 | 1 | summon/earth_skater.mcfunction:6 |
| 漂浮箭 | 1 | skill/chaos_archer/arrow.mcfunction:15 |
| 火星魂石 | 1 | skill/soul/give.mcfunction:34 |
| 火星魂石·地鸣 | 1 | skill/soul/use_mars.mcfunction:10 |
| 火车头 | 1 | summon/earth_atrain.mcfunction:5 |
| 炮台召唤 +1 | 1 | skill/tainted_archer/refill_turret.mcfunction:6 |
| 炮台已部署（存在上限 3） | 1 | skill/tainted_archer/turret_fire.mcfunction:31 |
| 炸弹兵魂石 | 1 | skill/soul/give.mcfunction:40 |
| 烛之武魂石 | 1 | skill/soul/give.mcfunction:39 |
| 熔火核心 | 1 | skill/tainted_archer/give_token_core.mcfunction:1 |
| 熔火核心已就绪 | 1 | skill/tainted_archer/refill_core.mcfunction:6 |
| 熔火核心：个炮台进入熔火形态（30 秒） | 1 | skill/tainted_archer/core_fire.mcfunction:12 |
| 熟练，锐利。他们是佼佼者，身后是无名的尸体。耗材一般的他们这么想着，永远刺不穿那虚无的隔层。 | 1 | skill/chaos/give_2.mcfunction:1 |
| 燃烧瓶已投出 | 1 | skill/arsonist/fire.mcfunction:3 |
| 猎杀：+5 饱食 +10 饱和，10 秒力量 I | 1 | skill/werewolf/feed.mcfunction:5 |
| 生灵已降临 | 1 | skill/earth/summon.mcfunction:9 |
| 生长激素：再生 VII 4 秒 / 生命提升 V 50 秒 / 缓慢 IV 60 秒 / 饥饿 XL 80 秒 | 1 | skill/chaos_alchemist/elixir_fire_somatropin.mcfunction:3 |
| 瞬息万变的世界不会容许片刻犹豫。拉弓搭箭的那刻，他们曾想过真正属于他们的战场会是这样的吗？ | 1 | skill/chaos/give_3.mcfunction:1 |
| 神龟药水：缓慢 IV + 抗性 III（40 秒） | 1 | skill/alchemist/elixir_turtle.mcfunction:3 |
| 离突然死亡还有 1 分钟 | 1 | game/timer_tick.mcfunction:12 |
| 离突然死亡还有 2 分钟 | 1 | game/timer_tick.mcfunction:11 |
| 离突然死亡还有 3 分钟 | 1 | game/timer_tick.mcfunction:10 |
| 离突然死亡还有 4 分钟 | 1 | game/timer_tick.mcfunction:9 |
| 种瓜得瓜，种豆得豆。劳作真正化为成果那一刻，他们立即断绝了对原来世界的念想。 | 1 | skill/chaos/give_21.mcfunction:1 |
| 秦始皇 | 1 | summon/earth_qin.mcfunction:2 |
| 纵火狂魂石 | 1 | skill/soul/give.mcfunction:37 |
| 缓慢箭 | 1 | skill/chaos_archer/arrow.mcfunction:22 |
| 缓慢药水：缓慢 IV（25 秒） | 1 | skill/tainted_alchemist/fire_slow.mcfunction:3 |
| 缓降箭 | 1 | skill/chaos_archer/arrow.mcfunction:30 |
| 缓降药水：90 秒 | 1 | skill/alchemist/elixir_slow_fall.mcfunction:3 |
| 职业战争MVP次数： | 1 | game/end.mcfunction:34 |
| 肌肉松弛剂：再生 II / 隐身 / 漂浮 / 虚弱（25 秒） | 1 | skill/chaos_alchemist/fire_relaxant.mcfunction:3 |
| 肾上腺素：速度 II / 伤害吸收 V / 中毒 II 40 秒 | 1 | skill/chaos_alchemist/fire_adrenaline.mcfunction:3 |
| 胜者： | 1 | game/end.mcfunction:17 |
| 自爆模块 | 1 | skill/venus/give_bomb.mcfunction:1 |
| 自爆模块冷却中 | 1 | skill/venus/bomb_cast.mcfunction:7 |
| 自爆模块已就绪 | 1 | skill/venus/give_bomb.mcfunction:2 |
| 自爆模块：舔狗 30 秒后复活 | 1 | skill/venus/bomb_fire.mcfunction:13 |
| 至少需要2名已选职业的玩家才能开始 | 1 | game/start.mcfunction:5 |
| 舔狗已复活 | 1 | skill/venus/dog_respawn.mcfunction:6 |
| 船夫 | 1 | summon/earth_boatman_wet.mcfunction:2 |
| 苯丙胺：速度 II / 跳跃 II（100 秒）/ 抗性 I 30 秒 | 1 | skill/chaos_alchemist/elixir_fire_amphetamine.mcfunction:3 |
| 药剂师魂石 | 1 | skill/soul/give.mcfunction:36 |
| 虚弱箭 | 1 | skill/chaos_archer/arrow.mcfunction:24 |
| 虚弱药水：虚弱 I（20 秒） | 1 | skill/tainted_alchemist/fire_weak.mcfunction:3 |
| 补水啦 | 1 | skill/earth/hydrator_death.mcfunction:5 |
| 补给：+1 口水 | 1 | skill/civil/auto.mcfunction:9 |
| 补给：+1 嗅闻令牌 | 1 | skill/werewolf/auto.mcfunction:9 |
| 补给：+1 狼蛋 | 1 | skill/tamer/auto.mcfunction:9 |
| 补给：iLsacuL +1 | 1 | skill/li_zhujunze/auto.mcfunction:7 |
| 补给：假核弹 +1 | 1 | skill/bomber/refill_fake.mcfunction:6 |
| 补给：召唤暴徒 +1 | 1 | skill/chaos_arsonist/auto.mcfunction:7 |
| 补给：召唤生灵 +1 | 1 | skill/earth/auto.mcfunction:7 |
| 补给：天堂制造 | 1 | skill/halley/auto.mcfunction:6 |
| 补给：小炸弹 +1 | 1 | skill/bomber/refill_small.mcfunction:6 |
| 补给：核弹 +1 | 1 | skill/tainted_bomber/refill_nuke.mcfunction:6 |
| 补给：漂浮陷阱 | 1 | skill/zhanshishi/refill_float.mcfunction:6 |
| 补给：蠹虫陷阱 | 1 | skill/zhanshishi/refill_worm.mcfunction:14 |
| 补给：辞令 | 1 | skill/zhuzhiwu/refill.mcfunction:6 |
| 补给：这是个陷阱！ | 1 | skill/zhanshishi/refill_hook.mcfunction:14 |
| 诅咒剑 | 1 | kit/mars.mcfunction:15 |
| 诅咒剑人们总是幻想电信号的集合可以轻易地改变世界。诅咒，破坏，恶咒。真正落到自己头上的，却是真切有形的战斧。 | 1 | skill/chaos/give_19.mcfunction:1 |
| 请先选择职业 | 1 | lobby/ready_toggle.mcfunction:7 |
| 赌徒之蛋已使用：下一次领域不消耗冷却 | 1 | skill/tainted_enchanter/redraw.mcfunction:5 |
| 超凡升天 | 1 | summon/earth_ascend.mcfunction:2 |
| 跟踪炸弹跟踪炸弹 | 1 | summon/bomber_track.mcfunction:2 |
| 跳跃太高药水：跳跃提升（5 秒） | 1 | skill/tainted_alchemist/elixir_fire_jump.mcfunction:3 |
| 跳跃箭 | 1 | skill/chaos_archer/arrow.mcfunction:18 |
| 跳跃药水：跳跃提升 X（10 秒） | 1 | skill/alchemist/fire_jump.mcfunction:3 |
| 踩中了漂浮陷阱！ | 1 | skill/zhanshishi/trigger_float.mcfunction:9 |
| 踩中了猛毒陷阱！ | 1 | skill/zhanshishi/trigger_poison.mcfunction:11 |
| 踩中了绊索陷阱！ | 1 | skill/zhanshishi/trigger_hook.mcfunction:10 |
| 踩中了蠹虫陷阱！ | 1 | skill/zhanshishi/trigger_worm.mcfunction:18 |
| 轰！ | 1 | skill/zhanshishi/trigger_boom.mcfunction:9 |
| 辞令右键使用：10 秒 辞令状态 | 1 | skill/zhuzhiwu/give_token.mcfunction:2 |
| 辞令：攻击 -4 / 攻速 x10 / 护甲 +10 / 韧性 +10（10 秒） | 1 | skill/zhuzhiwu/cizhi_cast.mcfunction:9 |
| 迅捷药水：速度 III（15 秒） | 1 | skill/alchemist/fire_speed.mcfunction:3 |
| 这不过是一场游戏而已。如此认为的他们并未如预想中陷入劣势。 | 1 | skill/chaos/give_6.mcfunction:1 |
| 这把弩不属于你，已没收 | 1 | skill/pirate/steal.mcfunction:4 |
| 进入突然死亡模式！ | 1 | game/sudden_death_start.mcfunction:2 |
| 速度箭 | 1 | skill/chaos_archer/arrow.mcfunction:20 |
| 里·弓箭手的弓已归还 | 1 | skill/tainted_archer/return_bow.mcfunction:6 |
| 野猪骑士的猪野猪骑士 | 1 | summon/earth_hogrider.mcfunction:5 |
| 金星魂石 | 1 | skill/soul/give.mcfunction:31 |
| 铁头盔僵尸 | 1 | summon/zombie_iron_helmet.mcfunction:4 |
| 铁套僵尸 | 1 | summon/zombie_iron_armor.mcfunction:2 |
| 锁 定 | 1 | skill/tainted_enchanter/fx/fx_c_11.mcfunction:2 |
| 门槛哥 | 1 | summon/earth_threshold.mcfunction:4 |
| 阴兵已现（20 秒） | 1 | summon/ghost_minion_pair.mcfunction:29 |
| 随从 | 1 | summon/earth_retainer.mcfunction:2 |
| 隐匿 | 1 | skill/assassin/give_item.mcfunction:4 |
| 隐匿冷却中 | 1 | skill/assassin/cast.mcfunction:5 |
| 隐匿就绪 | 1 | skill/assassin/handout.mcfunction:6 |
| 隐匿结束 | 1 | skill/assassin/unhide.mcfunction:4 |
| 隐匿：5 秒隐身 + 速度 III | 1 | skill/assassin/fire.mcfunction:8 |
| 隐身箭 | 1 | skill/chaos_archer/arrow.mcfunction:16 |
| 隐身药水：20 秒 | 1 | skill/alchemist/fire_invis.mcfunction:3 |
| 集合者 | 1 | summon/earth_gatherer.mcfunction:7 |
| 靶子 | 1 | summon/earth_target.mcfunction:2 |
| 领域展开 ・ 坐杀博徒 | 1 | skill/tainted_enchanter/start.mcfunction:10 |
| 领域展开：无量空渔 60 秒 | 1 | skill/tainted_fisher/domain_open.mcfunction:12 |
| 驯兽师魂石 | 1 | skill/soul/give.mcfunction:28 |
| 魂石·iLsacuL：召唤一只抗性提升 V 的 iLsacuL | 1 | skill/soul/li_apply.mcfunction:14 |
| 魂石·万物：4 只生灵将在此集结（2 秒） | 1 | skill/soul/earth_apply.mcfunction:11 |
| 魂石·传送已结束 | 1 | skill/soul/soul_ep_expire.mcfunction:13 |
| 魂石·传送枪 | 1 | skill/soul/use_ep.mcfunction:3 |
| 魂石·传送：红门 / 紫门（20 秒） | 1 | skill/soul/use_ep.mcfunction:9 |
| 魂石·兽群：20 秒内每 5 秒一波（狗 + 其他动物） | 1 | skill/soul/tamer_apply.mcfunction:7 |
| 魂石·地鸣已结束 | 1 | skill/soul/mars_expire.mcfunction:11 |
| 魂石·地鸣：巨人 20 秒 | 1 | skill/soul/use_mars.mcfunction:30 |
| 魂石·大型手炮：1 把多重射击手炮 + 3 发炮弹（20 秒） | 1 | skill/soul/use_pirate.mcfunction:16 |
| 魂石·天堂制造已结束 | 1 | skill/soul/halley_expire.mcfunction:4 |
| 魂石·天堂制造：20 秒内五度加速全场 | 1 | skill/soul/use_halley.mcfunction:9 |
| 魂石·幽影：隐身 20 秒，攻击玩家召唤阴兵 | 1 | skill/soul/ghost_apply.mcfunction:7 |
| 魂石·弹跳已结束 | 1 | skill/soul/slime_expire.mcfunction:9 |
| 魂石·弹跳：跳跃提升 III + 速度 I + 火箭跳（20 秒） | 1 | skill/soul/slime_apply.mcfunction:11 |
| 魂石·战意：力量 I（20 秒） | 1 | skill/soul/use_warrior.mcfunction:8 |
| 魂石·日蚀：10 格内其他人失明 10 秒，并被噪音持续干扰 20 秒 | 1 | skill/soul/sun_apply.mcfunction:12 |
| 魂石·暗袭：速度 II + 隐身 I（20 秒） | 1 | skill/soul/use_assassin.mcfunction:11 |
| 魂石·极速：20 秒移动速度 +200% | 1 | skill/soul/use_mercury.mcfunction:6 |
| 魂石·核弹：10 秒后第二波核弹 | 1 | skill/soul/use_bomb.mcfunction:14 |
| 魂石·核弹：第二波已落下 | 1 | skill/soul/bomb_delayed.mcfunction:8 |
| 魂石·激流已结束 | 1 | skill/soul/fisher_expire.mcfunction:11 |
| 魂石·激流：激流 I 三叉戟（20 秒） | 1 | skill/soul/use_fisher.mcfunction:24 |
| 魂石·疾射：无限 I 冲击 I（20 秒） | 1 | skill/soul/archer_apply.mcfunction:8 |
| 魂石·磐石：缓慢 III + 抗性 III（20 秒） | 1 | skill/soul/use_tank.mcfunction:7 |
| 魂石·纵火：1 秒内召来 5 只暴徒 | 1 | skill/soul/use_carson.mcfunction:10 |
| 魂石·纵火：5 只暴徒已全部登场 | 1 | skill/soul/carson_expire.mcfunction:5 |
| 魂石·舔狗：20 秒后自爆 | 1 | skill/soul/venus_apply.mcfunction:9 |
| 魂石·药剂已消散 | 1 | skill/soul/potion_expire.mcfunction:8 |
| 魂石·药剂：随机 2 瓶药水（20 秒后消失） | 1 | skill/soul/use_potion.mcfunction:15 |
| 魂石·血怒已消散 | 1 | skill/soul/zombie_expire.mcfunction:7 |
| 魂石·血怒：生命上限 +20、瞬间治疗 I、生命恢复 I（20 秒） | 1 | skill/soul/zombie_apply.mcfunction:9 |
| 魂石·起义：召唤 20 血起义领袖 | 1 | skill/soul/use_farm.mcfunction:22 |
| 魂石·辞锋已结束 | 1 | skill/soul/cizhi_expire.mcfunction:4 |
| 魂石·辞锋：20 秒内攻击有 20% 几率传送对手 | 1 | skill/soul/use_cizhi.mcfunction:9 |
| 魂石之弓 | 1 | skill/soul/archer_apply.mcfunction:3 |
| 魂石之弓已消失 | 1 | skill/soul/bow_expire.mcfunction:8 |
| 魂石之箭 | 1 | skill/soul/archer_apply.mcfunction:2 |
| 魂石门装填中… | 1 | skill/enderman/soul_use.mcfunction:3 |
| 魔物召唤蛋已补充 | 1 | skill/tainted_tamer/restock2.mcfunction:2 |
| 黄昏 | 1 | skill/tainted_fisher/cang_tick.mcfunction:2 |
| 黄色的树林里分出两条路 / 可惜我不能同时去涉足...... | 1 | skill/book15/poem_14.mcfunction:2 |
| 黑客 | 1 | summon/earth_hacker.mcfunction:2 |
| ！被诅咒了！ | 1 | skill/mars/curse.mcfunction:12 |

## 3. 生成文案改这里（直接改 .mcfunction 会被覆盖）

| 位置 | 内容 |
|---|---|
| `tools/gen_cards.py` 第 141 行 `KITS = [` | 43 张职业卡的简介/技能/概率等文案 |
| `kit/info/chaos`、`kit/info/enchanter`、`kit/info/tainted_enchanter` | 手维护卡片，直接改 |
| `skill/*/name_refresh`、`skill/tainted_enchanter/pity_name_*` | bossbar 标题大表 |
| `skill/sun/noise/*`、`music/*` | 素材/歌词 |

## 4. 逐文件明细


### `game/end.mcfunction`（对局流程）

- L16 `title` — 游戏结束
- L17 `title` — 胜者：
- L18 `tellraw` — [胜利]赢了！
- L22 `tellraw` — 正在高奏Queen的MVP凯歌：ISOxo - 非人类
- L26 `tellraw` — 正在高奏Vortifyage1970的MVP凯歌：上海アリス幻楽団 - 伊弉諾物質
- L30 `tellraw` — 正在高奏X__Aether的MVP凯歌：ISOxo - 非人类（StatTrak™）
- L34 `tellraw` — 职业战争MVP次数：
- L37 `tellraw` — 正在高奏的MVP凯歌：Laura Shigihara - Winning
- L40 `tellraw` — [平局]本局无幸存者
- L41 `tellraw` — [结束]本局被管理员终止

### `game/li_purge_verify.mcfunction`（对局流程）

- L8 `tellraw` — [警告]iLsacuL / 狼 未能完全清除，请检查未加载区块

### `game/reset.mcfunction`（对局流程）

- L53 `bossbar` — □ 橙门
- L56 `bossbar` — □ 蓝门
- L59 `bossbar` — □ 红门
- L62 `bossbar` — □ 紫门
- L83 `tellraw` — [系统]本局已重置，回到主大厅

### `game/start.mcfunction`（对局流程）

- L5 `tellraw` — 至少需要2名已选职业的玩家才能开始

### `game/start_impl.mcfunction`（对局流程）

- L63 `title` — 游戏开始

### `game/sudden_death_start.mcfunction`（对局流程）

- L2 `tellraw` — 进入突然死亡模式！

### `game/timer_tick.mcfunction`（对局流程）

- L9 `title` — 离突然死亡还有 4 分钟
- L10 `title` — 离突然死亡还有 3 分钟
- L11 `title` — 离突然死亡还有 2 分钟
- L12 `title` — 离突然死亡还有 1 分钟

### `kit/alchemist.mcfunction`（kit）

- L21 `tellraw` — 已选择药剂师

### `kit/archer.mcfunction`（kit）

- L19 `tellraw` — 已选择弓箭手

### `kit/arsonist.mcfunction`（kit）

- L19 `item-name` — 燃烧瓶
- L20 `tellraw` — 已选择纵火狂

### `kit/assassin.mcfunction`（kit）

- L21 `tellraw` — 已选择刺客

### `kit/bomber.mcfunction`（kit）

- L32 `tellraw` — 已选择炸弹兵

### `kit/burger.mcfunction`（kit）

- L22 `tellraw` — 已选择汉堡小子

### `kit/chaos.mcfunction`（kit）

- L18 `item-name` — 混沌重铸
- L19 `tellraw` — 已选择混沌战士

### `kit/chaos_alchemist.mcfunction`（kit）

- L21 `tellraw` — 已选择混沌药剂师

### `kit/chaos_archer.mcfunction`（kit）

- L21 `tellraw` — 已选择混沌弓箭手

### `kit/chaos_arsonist.mcfunction`（kit）

- L16 `item-name` — 打火石
- L24 `tellraw` — 已选择混沌纵火狂

### `kit/civil.mcfunction`（kit）

- L32 `tellraw` — 已选择文明小子

### `kit/earth.mcfunction`（kit）

- L24 `tellraw` — 已选择地球

### `kit/enchanter.mcfunction`（kit）

- L17 `item-lore/item-name` — 《神学大全》主手：-35% 移速、+1 攻击力、生命恢复 I副手：-10% 移速（升级速度减半）持有以成长，靠近其他人以增加升级速度
- L41 `tellraw` — 已选择附魔师

### `kit/enderman.mcfunction`（kit）

- L19 `tellraw` — 已选择末影人

### `kit/farmer.mcfunction`（kit）

- L18 `tellraw` — 已选择农夫

### `kit/fisher.mcfunction`（kit）

- L21 `tellraw` — 已选择渔夫

### `kit/ghost.mcfunction`（kit）

- L16 `tellraw` — 已选择幽灵

### `kit/halley.mcfunction`（kit）

- L30 `tellraw` — 已选择哈雷彗星

### `kit/li_general.mcfunction`（kit）

- L12 `item-name` — 小刀
- L20 `tellraw` — 已选择李将军

### `kit/li_zhujunze.mcfunction`（kit）

- L20 `tellraw` — 已选择李朱俊泽

### `kit/list/astral.mcfunction`（职业列表菜单）

- L1 `tellraw` — ═══ 星象 ═══
- L2 `tellraw` — [太阳]免疫一切状态效果的恒星化身免疫一切状态效果的恒星化身
- L3 `tellraw` — [水星]以极速与水流行动的青色行星化身以极速与水流行动的青色行星化身
- L4 `tellraw` — [金星]带着舔狗作战的灼热行星化身带着舔狗作战的灼热行星化身
- L5 `tellraw` — [地球]围绕地球的职业围绕地球的职业
- L6 `tellraw` — [哈雷彗星]号令极速掌控全场的高温彗星化身号令极速掌控全场的高温彗星化身
- L7 `tellraw` — [火星]掌控诅咒与混乱的邪恶行星化身掌控诅咒与混乱的邪恶行星化身
- L8 `tellraw` — [冥王星]体积微小的遗弃行星化身体积微小的遗弃行星化身
- L9 `tellraw` — [星象随机]只在星象职业里随机一个并直接确认只在星象职业里随机一个并直接确认
- L10 `tellraw` — [返回]回到分类列表

### `kit/list/classic.mcfunction`（职业列表菜单）

- L1 `tellraw` — ═══ 经典（表） ═══
- L2 `tellraw` — [战士]铁甲冲锋的正面战士铁甲冲锋的正面战士
- L3 `tellraw` — [弓箭手]远程消耗的射手远程消耗的射手
- L4 `tellraw` — [坦克]高护甲低速的肉盾高护甲低速的肉盾
- L5 `tellraw` — [刺客]高速突进的暗杀者高速突进的暗杀者
- L6 `tellraw` — [纵火狂]把战场烧成灰烬的纵火者把战场烧成灰烬的纵火者
- L7 `tellraw` — [幽灵]以速度与隐身周旋的脆弱潜行者以速度与隐身周旋的脆弱潜行者
- L8 `tellraw` — [渔夫]以三叉戟与水流作战的猎手以三叉戟与水流作战的猎手
- L9 `tellraw` — [海盗]依托斧头与手炮的强夺者依托斧头与手炮的强夺者
- L10 `tellraw` — [末影人]瞬移作战的突袭刺客瞬移作战的突袭刺客
- L11 `tellraw` — [史莱姆]灵活跳跃的杂耍者灵活跳跃的杂耍者
- L12 `tellraw` — [驯兽师]围绕动物的角色围绕动物的角色
- L13 `tellraw` — [药剂师]用多种药水强化自身的酿造者用多种药水强化自身的酿造者
- L14 `tellraw` — [农夫]收获耕种果实的劳作者收获耕种果实的劳作者
- L15 `tellraw` — [僵尸]多一条血条的血牛多一条血条的血牛
- L16 `tellraw` — [狼人]永不满足的嗜血追猎者永不满足的嗜血追猎者
- L17 `tellraw` — [炸弹兵]掌握巧妙爆炸的破坏者掌握巧妙爆炸的破坏者
- L18 `tellraw` — [附魔师]以知识不断成长的求道者以知识不断成长的求道者
- L19 `tellraw` — [表职业随机]只在经典（表）职业里随机一个并直接确认只在经典（表）职业里随机一个并直接确认
- L20 `tellraw` — [返回]回到分类列表

### `kit/list/classic_chaos.mcfunction`（职业列表菜单）

- L1 `tellraw` — ═══ 经典（混沌） ═══
- L2 `tellraw` — [混沌战士]使一切陷入无法挽回的罪人使一切陷入无法挽回的罪人
- L3 `tellraw` — [混沌弓箭手]倾泻魔法弹药的神射手倾泻魔法弹药的神射手
- L4 `tellraw` — [混沌药剂师]用混乱药剂决定战局的化合者用混乱药剂决定战局的化合者
- L5 `tellraw` — [混沌纵火狂]与暴徒共同作恶的乱暴疯子与暴徒共同作恶的乱暴疯子
- L6 `tellraw` — [返回]回到分类列表

### `kit/list/classic_tainted.mcfunction`（职业列表菜单）

- L1 `tellraw` — ═══ 经典（里） ═══
- L2 `tellraw` — [里·战士]签订恶魔契约的狂暴战士签订恶魔契约的狂暴战士
- L3 `tellraw` — [里·弓箭手]建立炮台摧毁敌人的射手工程师建立炮台摧毁敌人的射手工程师
- L4 `tellraw` — [里·坦克]用荆棘反弹伤害的致命肉盾用荆棘反弹伤害的致命肉盾
- L5 `tellraw` — [里·纵火狂]将敌人无情点燃的消耗狂徒将敌人无情点燃的消耗狂徒
- L6 `tellraw` — [里·幽灵]失明但强大的怨念化身失明但强大的怨念化身
- L7 `tellraw` — [里·渔夫]用术式和领域掌控全场的水中猎手用术式和领域掌控全场的水中猎手
- L8 `tellraw` — [里·驯兽师]驱使亡灵与魔物作战的召唤者驱使亡灵与魔物作战的召唤者
- L9 `tellraw` — [里·史莱姆]把跳跃蓄成一发火箭的弹跳者把跳跃蓄成一发火箭的弹跳者
- L10 `tellraw` — [里·炸弹兵]狂轰滥炸敌人的疯狂者狂轰滥炸敌人的疯狂者
- L11 `tellraw` — [里·末影人]在墙与墙之间开洞的传送者在墙与墙之间开洞的传送者
- L12 `tellraw` — [里·农夫]让耕作化作暴动的起义者让耕作化作暴动的起义者
- L13 `tellraw` — [里·附魔师]用抽卡变强的癫狂赌徒用抽卡变强的癫狂赌徒
- L14 `tellraw` — [里·药剂师]用多种药水削弱对手的投毒者用多种药水削弱对手的投毒者
- L15 `tellraw` — [里职业随机]只在经典（里）职业里随机一个并直接确认只在经典（里）职业里随机一个并直接确认
- L16 `tellraw` — [返回]回到分类列表

### `kit/list/history.mcfunction`（职业列表菜单）

- L1 `tellraw` — ═══ 历史 ═══
- L2 `tellraw` — [烛之武]以辞令退敌的说客以辞令退敌的说客
- L3 `tellraw` — [李将军]持重弓一箭定胜负的狙击者持重弓一箭定胜负的狙击者
- L4 `tellraw` — [返回]回到分类列表

### `kit/list/meme.mcfunction`（职业列表菜单）

- L1 `tellraw` — ═══ 抽象 ═══
- L2 `tellraw` — [文明小子]惩奸除恶的板砖美猴王惩奸除恶的板砖美猴王
- L3 `tellraw` — [李朱俊泽]围绕李朱俊泽的职业围绕李朱俊泽的职业
- L4 `tellraw` — [汉堡小子]制作汉堡兽摧毁一切之人制作汉堡兽摧毁一切之人
- L5 `tellraw` — [返回]回到分类列表

### `kit/list/operator.mcfunction`（职业列表菜单）

- L1 `tellraw` — ═══ 职业职业 ═══
- L2 `tellraw` — [陷阱师]用陷阱协助作战的阴险者用陷阱协助作战的阴险者
- L3 `tellraw` — [返回]回到分类列表

### `kit/list.mcfunction`（kit）

- L1 `tellraw` — ═══════ 选择职业 ═══════
- L2 `tellraw` — ── 分类 ──
- L3 `tellraw` — [经典（表）]简单而经典的标准职业简单而经典的标准职业
- L4 `tellraw` — [经典（里）]堕化后获得强大能力的黑暗职业堕化后获得强大能力的黑暗职业
- L5 `tellraw` — [经典（混沌）]拥抱混沌后的混乱职业拥抱混沌后的混乱职业
- L6 `tellraw` — [星象]基于星座、天象的星体化身基于星座、天象的星体化身
- L7 `tellraw` — [职业职业]参考明日方舟，带有独特机制的职业参考明日方舟，带有独特机制的职业
- L8 `tellraw` — [抽象]带有捏他的搞笑职业带有捏他的搞笑职业
- L9 `tellraw` — [历史]基于历史人物、事件的职业基于历史人物、事件的职业
- L10 `tellraw` — [全职业随机]在全部已实装职业里随机一个并直接确认全部已实装职业里随机一个并直接确认
- L11 `tellraw` — [返回]回到大厅菜单

### `kit/mars.mcfunction`（kit）

- L15 `item-name` — 诅咒剑
- L18 `item-lore/item-name` — 地鸣地鸣一次性：召唤巨人。
- L21 `tellraw` — 已选择火星

### `kit/mercury.mcfunction`（kit）

- L26 `tellraw` — 已选择水星

### `kit/pirate.mcfunction`（kit）

- L18 `item-name` — 手炮
- L26 `tellraw` — 已选择海盗

### `kit/pluto.mcfunction`（kit）

- L23 `tellraw` — 已选择冥王星

### `kit/slime.mcfunction`（kit）

- L19 `tellraw` — 已选择史莱姆

### `kit/sun.mcfunction`（kit）

- L26 `tellraw` — 已选择太阳

### `kit/tainted_alchemist.mcfunction`（kit）

- L21 `tellraw` — 已选择里·药剂师
- L22 `tellraw` — 右键「药剂」投出三瓶之一，冷却 50 秒后补满；「秘药」每条命一次

### `kit/tainted_archer.mcfunction`（kit）

- L16 `item-name` — 小锤40
- L33 `tellraw` — 已选择里·弓箭手

### `kit/tainted_arsonist.mcfunction`（kit）

- L20 `tellraw` — 已选择里·纵火狂

### `kit/tainted_bomber.mcfunction`（kit）

- L27 `tellraw` — 已选择里·炸弹兵

### `kit/tainted_enchanter.mcfunction`（kit）

- L15 `item-lore/item-name` — 单抽右键：受 3 点伤害抽一次与十连共享 1 秒冷却
- L16 `item-lore/item-name` — 十连右键：受 20 点伤害连抽十次与单抽共享 10 秒冷却
- L53 `tellraw` — 已选择里·附魔师

### `kit/tainted_enderman.mcfunction`（kit）

- L15 `item-name` — 传送枪
- L21 `tellraw` — 已选择里·末影人

### `kit/tainted_farmer.mcfunction`（kit）

- L20 `item-name` — 开始一场起义
- L21 `item-name` — 召集农民
- L25 `tellraw` — 已选择里·农夫

### `kit/tainted_fisher.mcfunction`（kit）

- L24 `tellraw` — 已选择里·渔夫

### `kit/tainted_ghost.mcfunction`（kit）

- L19 `tellraw` — 已选择里·幽灵

### `kit/tainted_slime.mcfunction`（kit）

- L19 `tellraw` — 已选择里·史莱姆

### `kit/tainted_tamer.mcfunction`（kit）

- L23 `tellraw` — 已选择里·驯兽师

### `kit/tainted_tank.mcfunction`（kit）

- L21 `tellraw` — 已选择里·坦克

### `kit/tainted_warrior.mcfunction`（kit）

- L17 `item-name` — 狂战士药水
- L19 `tellraw` — 已选择里·战士

### `kit/tamer.mcfunction`（kit）

- L37 `tellraw` — 已选择驯兽师

### `kit/tank.mcfunction`（kit）

- L24 `tellraw` — 已选择坦克

### `kit/venus.mcfunction`（kit）

- L38 `tellraw` — 已选择金星

### `kit/warrior.mcfunction`（kit）

- L19 `tellraw` — 已选择战士

### `kit/werewolf.mcfunction`（kit）

- L17 `item-name` — 嗜血狼牙
- L24 `tellraw` — 已选择狼人

### `kit/zhanshishi.mcfunction`（kit）

- L38 `tellraw` — 已选择陷阱师

### `kit/zhuzhiwu.mcfunction`（kit）

- L27 `tellraw` — 已选择烛之武

### `kit/zombie.mcfunction`（kit）

- L20 `tellraw` — 已选择僵尸

### `load.mcfunction`（load.mcfunction）

- L741 `bossbar` — 剑 · 附魔等级 0
- L747 `bossbar` — 剑 · 附魔等级 0
- L753 `bossbar` — 剑 · 附魔等级 0
- L759 `bossbar` — 剑 · 附魔等级 0
- L765 `bossbar` — 剑 · 附魔等级 0
- L771 `bossbar` — 剑 · 附魔等级 0
- L777 `bossbar` — 剑 · 附魔等级 0
- L783 `bossbar` — 剑 · 附魔等级 0
- L789 `bossbar` — 护甲 · 附魔等级 0
- L795 `bossbar` — 护甲 · 附魔等级 0
- L801 `bossbar` — 护甲 · 附魔等级 0
- L807 `bossbar` — 护甲 · 附魔等级 0
- L813 `bossbar` — 护甲 · 附魔等级 0
- L819 `bossbar` — 护甲 · 附魔等级 0
- L825 `bossbar` — 护甲 · 附魔等级 0
- L831 `bossbar` — 护甲 · 附魔等级 0

### `lobby/build_stands.mcfunction`（大厅）

- L23 `item-name` — 燃烧瓶
- L27 `item-name` — 手炮
- L43 `item-name` — 嗜血狼牙
- L45 `item-name` — 狂战士药水
- L47 `item-name` — 小锤40

### `lobby/enter.mcfunction`（大厅）

- L16 `title` — 右键钓竿准备

### `lobby/give_items.mcfunction`（大厅）

- L4 `item-name` — 已准备
- L5 `item-name` — 准备
- L7 `item-name` — 大厅剑

### `lobby/menu.mcfunction`（大厅）

- L1 `tellraw` — ═══════ 职业战争 ═══════
- L2 `tellraw` — [ 选择职业 ]查看职业并选择
- L3 `tellraw` — [ 选择地图 ]选择对战地图
- L4 `tellraw` — [ 初始化我 ]重置自身状态

### `lobby/ready_check.mcfunction`（大厅）

- L6 `tellraw` — 只剩未准备

### `lobby/ready_off.mcfunction`（大厅）

- L7 `title` — 已取消准备

### `lobby/ready_on.mcfunction`（大厅）

- L7 `title` — 已准备

### `lobby/ready_toggle.mcfunction`（大厅）

- L7 `title` — 请先选择职业
- L8 `tellraw` — 你还没有选择职业，无法准备。

### `lobby/reset_self.mcfunction`（大厅）

- L4 `title` — 已重置

### `map/select_arena.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：竞技场

### `map/select_cobblestone.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：君士坦丁堡

### `map/select_desert.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：沙漠

### `map/select_duality.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：祭坛

### `map/select_earth.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：地球

### `map/select_mansion.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：豪宅

### `map/select_menu.mcfunction`（地图）

- L2 `tellraw` — ═══════ 选择地图 ═══════
- L3 `tellraw` — [ 沙漠 ]经典沙漠地图
- L4 `tellraw` — [ 雪原 ]积雪覆盖的雪原地图
- L5 `tellraw` — [ 地球 ]围绕地球的地图
- L6 `tellraw` — [ 豪宅 ]四层高的豪宅地图
- L7 `tellraw` — [ 君士坦丁堡 ]被高大围墙围绕的四方城市
- L8 `tellraw` — [ 多伦多 ]带有矿车交通的现代都市
- L9 `tellraw` — [ 海洋 ]充满水与桥的优美岛屿群
- L10 `tellraw` — [ 矿井 ]逐层深入的地底战场
- L11 `tellraw` — [ 祭坛 ]对称的二元祭祀竞技场
- L12 `tellraw` — [ 随机 ]随机地图
- L13 `tellraw` — [ 返回 ]返回主菜单

### `map/select_mineshaft.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：矿井

### `map/select_ocean.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：海洋

### `map/select_random.mcfunction`（地图）

- L5 `tellraw` — [地图]已选择：随机

### `map/select_snow.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：雪原

### `map/select_toronto.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：多伦多

### `map/select_xian.mcfunction`（地图）

- L4 `tellraw` — [地图]已选择：西安

### `map/toronto/cart_1.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_10.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_11.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_2.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_3.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_4.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_5.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_6.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_7.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_8.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `map/toronto/cart_9.mcfunction`（地图）

- L6 `title` — 矿车 +1

### `player/eliminate.mcfunction`（player）

- L22 `title` — 你死完了！
- L25 `tellraw` — [淘汰]已死完

### `skill/alchemist/elixir_fire_res.mcfunction`（技能·alchemist）

- L3 `title` — 抗火药水：3 分钟

### `skill/alchemist/elixir_slow_fall.mcfunction`（技能·alchemist）

- L3 `title` — 缓降药水：90 秒

### `skill/alchemist/elixir_strength.mcfunction`（技能·alchemist）

- L3 `title` — 力量药水：40 秒

### `skill/alchemist/elixir_turtle.mcfunction`（技能·alchemist）

- L3 `title` — 神龟药水：缓慢 IV + 抗性 III（40 秒）

### `skill/alchemist/fire_invis.mcfunction`（技能·alchemist）

- L3 `title` — 隐身药水：20 秒

### `skill/alchemist/fire_jump.mcfunction`（技能·alchemist）

- L3 `title` — 跳跃药水：跳跃提升 X（10 秒）

### `skill/alchemist/fire_regen.mcfunction`（技能·alchemist）

- L3 `title` — 再生药水：生命恢复 II（15 秒）

### `skill/alchemist/fire_speed.mcfunction`（技能·alchemist）

- L3 `title` — 迅捷药水：速度 III（15 秒）

### `skill/alchemist/give_elixir_fire_res.mcfunction`（技能·alchemist）

- L1 `item-name` — 抗火药水

### `skill/alchemist/give_elixir_slow_fall.mcfunction`（技能·alchemist）

- L1 `item-name` — 缓降药水

### `skill/alchemist/give_elixir_strength.mcfunction`（技能·alchemist）

- L1 `item-name` — 力量药水

### `skill/alchemist/give_elixir_turtle.mcfunction`（技能·alchemist）

- L1 `item-name` — 神龟药水

### `skill/alchemist/give_invis.mcfunction`（技能·alchemist）

- L1 `item-name` — 隐匿药剂

### `skill/alchemist/give_jump.mcfunction`（技能·alchemist）

- L1 `item-name` — 跳跃药剂

### `skill/alchemist/give_regen.mcfunction`（技能·alchemist）

- L1 `item-name` — 再生药剂

### `skill/alchemist/give_speed.mcfunction`（技能·alchemist）

- L1 `item-name` — 迅捷药剂

### `skill/alchemist/refill_full.mcfunction`（技能·alchemist）

- L4 `title` — 药剂已补满

### `skill/archer/refill.mcfunction`（技能·archer）

- L8 `title` — 换弹完成：14 支箭

### `skill/archer/return.mcfunction`（技能·archer）

- L6 `tellraw` — 弓箭手的弓已归还

### `skill/archer/steal.mcfunction`（技能·archer）

- L4 `title` — 这把弓不属于你，已没收
- L7 `tellraw` — 捡走了弓箭手的弓，30 秒后归还

### `skill/arsonist/fire.mcfunction`（技能·arsonist）

- L3 `title` — 燃烧瓶已投出

### `skill/arsonist/give.mcfunction`（技能·arsonist）

- L2 `item-name` — 燃烧瓶
- L5 `title` — +1 燃烧瓶

### `skill/assassin/cast.mcfunction`（技能·assassin）

- L5 `title` — 隐匿冷却中

### `skill/assassin/fire.mcfunction`（技能·assassin）

- L8 `title` — 隐匿：5 秒隐身 + 速度 III

### `skill/assassin/give_item.mcfunction`（技能·assassin）

- L4 `item-name` — 隐匿

### `skill/assassin/handout.mcfunction`（技能·assassin）

- L6 `title` — 隐匿就绪

### `skill/assassin/unhide.mcfunction`（技能·assassin）

- L4 `title` — 隐匿结束

### `skill/bomber/give_big.mcfunction`（技能·bomber）

- L1 `item-name` — 大炸弹

### `skill/bomber/give_fake.mcfunction`（技能·bomber）

- L1 `item-name` — 假核弹

### `skill/bomber/give_nuke.mcfunction`（技能·bomber）

- L1 `item-name` — 核弹

### `skill/bomber/give_small.mcfunction`（技能·bomber）

- L2 `item-name` — 小炸弹

### `skill/bomber/give_track.mcfunction`（技能·bomber）

- L1 `item-name` — 跟踪炸弹

### `skill/bomber/refill_big.mcfunction`（技能·bomber）

- L6 `title` — 补给：大炸弹 +1

### `skill/bomber/refill_fake.mcfunction`（技能·bomber）

- L6 `title` — 补给：假核弹 +1

### `skill/bomber/refill_small.mcfunction`（技能·bomber）

- L6 `title` — 补给：小炸弹 +1

### `skill/bomber/refill_track.mcfunction`（技能·bomber）

- L6 `title` — 补给：跟踪炸弹 +1

### `skill/book15/poem_1.mcfunction`（技能·book15）

- L2 `tellraw` — “日高犹掩水窗眠，枕簟清凉八月天。泊处或依沽酒店......宿时多伴钓鱼船。”

### `skill/book15/poem_10.mcfunction`（技能·book15）

- L2 `tellraw` — “......我们的情人 / 不过是随便借个名字 / 用幻想吹出的肥皂泡！”

### `skill/book15/poem_11.mcfunction`（技能·book15）

- L2 `tellraw` — “我没有名字 / 我不过才两天大......”

### `skill/book15/poem_12.mcfunction`（技能·book15）

- L2 `tellraw` — “从一颗沙粒中见世界 / 于一朵鲜花上见天堂 / 你的掌心握住无限 / 永恒不过刹那之间...。”

### `skill/book15/poem_13.mcfunction`（技能·book15）

- L2 `tellraw` — “在苦涩悲伤中 / 我诅咒我的星辰 / 是它使我的爱恋如此崇高......而我却如此低贱。”

### `skill/book15/poem_14.mcfunction`（技能·book15）

- L2 `tellraw` — 黄色的树林里分出两条路 / 可惜我不能同时去涉足......

### `skill/book15/poem_15.mcfunction`（技能·book15）

- L2 `tellraw` — “生年何时始？怀愁即俟死！念此自感伤......泣下不能已。”

### `skill/book15/poem_16.mcfunction`（技能·book15）

- L2 `tellraw` — “我们无法理解 / 我们无法交流 / 我们是两道波频完全相异的电波......”

### `skill/book15/poem_2.mcfunction`（技能·book15）

- L2 `tellraw` — “退身江海应无用，忧国朝廷自有贤......且向钱唐湖上去，冷吟闲醉二三年。”

### `skill/book15/poem_3.mcfunction`（技能·book15）

- L2 `tellraw` — “......语倾三峡水，目视十行书。”

### `skill/book15/poem_4.mcfunction`（技能·book15）

- L2 `tellraw` — “昨夜月明天似水，今晨月落水如天......天长水远人何处，芦苇萧萧一抹烟。”

### `skill/book15/poem_5.mcfunction`（技能·book15）

- L2 `tellraw` — “万古到头归一死，醉乡葬地有高原......”

### `skill/book15/poem_6.mcfunction`（技能·book15）

- L2 `tellraw` — “莫对月明思往事，也知消减年年。无端鹤唳一声传......西风吹只影，刚是早秋天。”

### `skill/book15/poem_7.mcfunction`（技能·book15）

- L2 `tellraw` — “岐王宅里寻常见，崔九堂前几度闻......正是江南好风景，落花时节又逢君。”

### `skill/book15/poem_8.mcfunction`（技能·book15）

- L2 `tellraw` — “寻浊酒，试吟篇。避人鸥鹭更翩翩......五更犹作钱塘梦，睡觉方知过眼前。‌‌”

### `skill/book15/poem_9.mcfunction`（技能·book15）

- L2 `tellraw` — “天空是我翅膀下的湖 / 我航行着 / 在银河霞光里挣出一条澄澈的路 / 增添动力的是寒素的片帆 / 照临虚空的是仅煴熜的蜡烛......”

### `skill/book15/roll_sword.mcfunction`（技能·book15）

- L3 `title` — 剑附魔已排队：把金剑拿在手上会自动附上

### `skill/burger/announce.mcfunction`（技能·burger）

- L3 `tellraw` — [汉堡小子]汉堡小子蓄力已达秒，汉堡兽即将诞生...

### `skill/burger/summon.mcfunction`（技能·burger）

- L2 `tellraw` — 汉堡兽降临！

### `skill/chaos/cast.mcfunction`（技能·chaos）

- L5 `title` — 混沌重铸冷却中

### `skill/chaos/cast_do.mcfunction`（技能·chaos）

- L5 `title` — 混沌重铸
- L8 `item-name` — 混沌重铸

### `skill/chaos/give_1.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 默认并不代表着弱小。相反，它们故意使其强大，为了盛宴的传播与喝采。

### `skill/chaos/give_10.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 大型手炮“人人为我......后半句怎么说来着？”

### `skill/chaos/give_11.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — “让火焰烬化一切！”

### `skill/chaos/give_12.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 小锤40“Build them up, break them down.”

### `skill/chaos/give_13.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 嗜血狼牙离群者而不是害群之马。这是他们回归的唯一机会。

### `skill/chaos/give_14.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 淳朴的他们大多不理解现状。但当那长度与他们不相称的兵器飞回时，他们都熟习地接在手中。

### `skill/chaos/give_15.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — “我的学生们还在看着我呢，再让我耍会帅吧”

### `skill/chaos/give_16.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 它们一致认为它会使仪式变得无趣。沥沥流出的鲜血是它最后无力的辩驳。

### `skill/chaos/give_17.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 他早已死过一次，所以现在只是重复动作。

### `skill/chaos/give_18.mcfunction`（技能·chaos）

- L1 `item-lore` — 无数悲叹的灵魂徘徊在其掌心。无法带来乐趣之人会被回收。

### `skill/chaos/give_19.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 诅咒剑人们总是幻想电信号的集合可以轻易地改变世界。诅咒，破坏，恶咒。真正落到自己头上的，却是真切有形的战斧。

### `skill/chaos/give_2.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 熟练，锐利。他们是佼佼者，身后是无名的尸体。耗材一般的他们这么想着，永远刺不穿那虚无的隔层。

### `skill/chaos/give_20.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 大将军不想成为那个身份的他令人失望。他的扮演者们是跳梁小丑，从来不懂真正的尊严。

### `skill/chaos/give_21.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 种瓜得瓜，种豆得豆。劳作真正化为成果那一刻，他们立即断绝了对原来世界的念想。

### `skill/chaos/give_22.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 《神学大全》求道者以为知识永远是祝福。实际上，他们只是会将诅咒化作力量，无论代价。

### `skill/chaos/give_3.mcfunction`（技能·chaos）

- L1 `item-lore` — 瞬息万变的世界不会容许片刻犹豫。拉弓搭箭的那刻，他们曾想过真正属于他们的战场会是这样的吗？

### `skill/chaos/give_4.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 水星剑以为速度可以逃离一切的它没有注意到插入心脏的熟悉利刃。

### `skill/chaos/give_5.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 混乱与癫狂支配着他们，意味着他们绝对无法想象真正的混沌。

### `skill/chaos/give_6.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 这不过是一场游戏而已。如此认为的他们并未如预想中陷入劣势。

### `skill/chaos/give_7.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 他们最先习惯了世界的变革。毕竟予取予求者不用思考来处，只须打开来路。

### `skill/chaos/give_8.mcfunction`（技能·chaos）

- L1 `item-lore/item-name` — 它每天都在升起，没有人问过它是否愿意。

### `skill/chaos/give_9.mcfunction`（技能·chaos）

- L1 `item-lore` — 权柄。别无所需。

### `skill/chaos/start.mcfunction`（技能·chaos）

- L3 `item-lore/item-name` — 默认并不代表着弱小。相反，它们故意使其强大，为了盛宴的传播与喝采。

### `skill/chaos_alchemist/elixir_fire_amphetamine.mcfunction`（技能·chaos_alchemist）

- L3 `title` — 苯丙胺：速度 II / 跳跃 II（100 秒）/ 抗性 I 30 秒

### `skill/chaos_alchemist/elixir_fire_anodyne.mcfunction`（技能·chaos_alchemist）

- L3 `title` — 安乐剂：力量 II 20 秒 / 凋零 II / 失明 15 秒

### `skill/chaos_alchemist/elixir_fire_somatropin.mcfunction`（技能·chaos_alchemist）

- L3 `title` — 生长激素：再生 VII 4 秒 / 生命提升 V 50 秒 / 缓慢 IV 60 秒 / 饥饿 XL 80 秒

### `skill/chaos_alchemist/fire_adrenaline.mcfunction`（技能·chaos_alchemist）

- L3 `title` — 肾上腺素：速度 II / 伤害吸收 V / 中毒 II 40 秒

### `skill/chaos_alchemist/fire_ipecac.mcfunction`（技能·chaos_alchemist）

- L3 `title` — 吐根酊：抗性 III / 挖掘疲劳 VII / 中毒（20/20/40 秒）

### `skill/chaos_alchemist/fire_relaxant.mcfunction`（技能·chaos_alchemist）

- L3 `title` — 肌肉松弛剂：再生 II / 隐身 / 漂浮 / 虚弱（25 秒）

### `skill/chaos_alchemist/give_adrenaline.mcfunction`（技能·chaos_alchemist）

- L1 `item-name` — 肾上腺素

### `skill/chaos_alchemist/give_elixir_amphetamine.mcfunction`（技能·chaos_alchemist）

- L1 `item-name` — 苯丙胺

### `skill/chaos_alchemist/give_elixir_anodyne.mcfunction`（技能·chaos_alchemist）

- L1 `item-name` — 安乐剂

### `skill/chaos_alchemist/give_elixir_somatropin.mcfunction`（技能·chaos_alchemist）

- L1 `item-name` — 生长激素

### `skill/chaos_alchemist/give_ipecac.mcfunction`（技能·chaos_alchemist）

- L1 `item-name` — 吐根酊

### `skill/chaos_alchemist/give_relaxant.mcfunction`（技能·chaos_alchemist）

- L1 `item-name` — 肌肉松弛剂

### `skill/chaos_alchemist/refill_full.mcfunction`（技能·chaos_alchemist）

- L3 `title` — 药剂已补满

### `skill/chaos_archer/arrow.mcfunction`（技能·chaos_archer）

- L14 `item-name` — 夜视箭
- L15 `item-name` — 漂浮箭
- L16 `item-name` — 隐身箭
- L17 `item-name` — 抗性箭
- L18 `item-name` — 跳跃箭
- L19 `item-name` — 凋零箭
- L20 `item-name` — 速度箭
- L21 `item-name` — 反胃箭
- L22 `item-name` — 缓慢箭
- L23 `item-name` — 光灵箭
- L24 `item-name` — 虚弱箭
- L25 `item-name` — 治疗箭
- L26 `item-name` — 伤害箭
- L27 `item-name` — 力量箭
- L28 `item-name` — 中毒箭
- L29 `item-name` — 恢复箭
- L30 `item-name` — 缓降箭

### `skill/chaos_arsonist/auto.mcfunction`（技能·chaos_arsonist）

- L7 `title` — 补给：召唤暴徒 +1

### `skill/chaos_arsonist/give_egg.mcfunction`（技能·chaos_arsonist）

- L3 `item-name` — 召唤暴徒

### `skill/chaos_arsonist/summon_skeleton_fire.mcfunction`（技能·chaos_arsonist）

- L2 `item-name` — 暴徒

### `skill/chaos_arsonist/summon_skeleton_tnt.mcfunction`（技能·chaos_arsonist）

- L2 `item-name` — 暴徒

### `skill/chaos_arsonist/summon_zombie_baby.mcfunction`（技能·chaos_arsonist）

- L3 `item-name` — 暴徒

### `skill/chaos_arsonist/summon_zombie_shield.mcfunction`（技能·chaos_arsonist）

- L3 `item-name` — 暴徒

### `skill/civil/auto.mcfunction`（技能·civil）

- L9 `title` — 补给：+1 口水

### `skill/civil/demon_cast.mcfunction`（技能·civil）

- L7 `title` — 恶魔形态冷却中

### `skill/civil/demon_end.mcfunction`（技能·civil）

- L17 `title` — 恶魔形态结束

### `skill/civil/demon_start.mcfunction`（技能·civil）

- L20 `title` — 恶魔形态
- L21 `title` — 60 秒

### `skill/civil/give_demon_spit.mcfunction`（技能·civil）

- L1 `item-name` — 恶魔口水

### `skill/civil/give_demon_token.mcfunction`（技能·civil）

- L1 `item-name` — 恶魔形态

### `skill/civil/give_spit.mcfunction`（技能·civil）

- L1 `item-name` — 口水

### `skill/earth/auto.mcfunction`（技能·earth）

- L7 `title` — 补给：召唤生灵 +1

### `skill/earth/explainer_leave.mcfunction`（技能·earth）

- L7 `tellraw` — 讲解石

### `skill/earth/give_egg.mcfunction`（技能·earth）

- L2 `item-name` — 召唤生灵

### `skill/earth/hydrator_death.mcfunction`（技能·earth）

- L5 `tellraw` — 补水啦

### `skill/earth/leaker_report.mcfunction`（技能·earth）

- L2 `tellraw` — 本次事故责任人是

### `skill/earth/summon.mcfunction`（技能·earth）

- L9 `title` — 生灵已降临

### `skill/enchanter/apply_sword_fire_aspect.mcfunction`（技能·enchanter）

- L24 `tellraw` — [附魔]剑 · 火焰附加级

### `skill/enchanter/apply_sword_knockback.mcfunction`（技能·enchanter）

- L24 `tellraw` — [附魔]剑 · 击退级

### `skill/enchanter/apply_sword_sharpness.mcfunction`（技能·enchanter）

- L24 `tellraw` — [附魔]剑 · 锋利级

### `skill/enchanter/apply_sword_smite.mcfunction`（技能·enchanter）

- L24 `tellraw` — [附魔]剑 · 亡灵杀手级

### `skill/enchanter/apply_sword_sweeping.mcfunction`（技能·enchanter）

- L24 `tellraw` — [附魔]剑 · 横扫之刃级

### `skill/enchanter/en_aqua_affinity.mcfunction`（技能·enchanter）

- L22 `tellraw` — [附魔]护甲 · 水下速掘级

### `skill/enchanter/en_blast_protection.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 爆炸保护级

### `skill/enchanter/en_depth_strider.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 深海探索者级

### `skill/enchanter/en_feather_falling.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 摔落保护级

### `skill/enchanter/en_fire_protection.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 火焰保护级

### `skill/enchanter/en_frost_walker.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 冰霜行者级

### `skill/enchanter/en_projectile_protection.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 弹射保护级

### `skill/enchanter/en_protection.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 保护级

### `skill/enchanter/en_respiration.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 水下呼吸级

### `skill/enchanter/en_soul_speed.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 灵魂疾行级

### `skill/enchanter/en_swift_sneak.mcfunction`（技能·enchanter）

- L24 `tellraw` — [附魔]护甲 · 迅捷潜行级

### `skill/enchanter/en_thorns.mcfunction`（技能·enchanter）

- L33 `tellraw` — [附魔]护甲 · 荆棘级

### `skill/enchanter/sw_queue.mcfunction`（技能·enchanter）

- L8 `title` — 剑升到级（拿剑时补附魔）

### `skill/enderman/fire.mcfunction`（技能·enderman）

- L3 `title` — 末影之珠已投出

### `skill/enderman/give.mcfunction`（技能·enderman）

- L6 `title` — 末影之珠 +1

### `skill/enderman/kit_use.mcfunction`（技能·enderman）

- L3 `title` — 传送枪装填中

### `skill/enderman/portal_close.mcfunction`（技能·enderman）

- L3 `bossbar` — □ 橙门
- L6 `bossbar` — □ 蓝门
- L9 `bossbar` — □ 红门
- L12 `bossbar` — □ 紫门

### `skill/enderman/portal_place.mcfunction`（技能·enderman）

- L44 `bossbar` — ■ 橙门
- L47 `bossbar` — ■ 蓝门
- L50 `bossbar` — ■ 红门
- L53 `bossbar` — ■ 紫门

### `skill/enderman/portal_ray.mcfunction`（技能·enderman）

- L47 `title` — 太远了，20 格内无可开门墙面

### `skill/enderman/soul_use.mcfunction`（技能·enderman）

- L3 `title` — 魂石门装填中…

### `skill/fisher/cast.mcfunction`（技能·fisher）

- L5 `title` — 寻戟冷却中

### `skill/fisher/fire.mcfunction`（技能·fisher）

- L2 `title` — 你已有三叉戟
- L4 `title` — 三叉戟未离场

### `skill/fisher/give_egg.mcfunction`（技能·fisher）

- L2 `item-name` — 寻戟

### `skill/fisher/handout.mcfunction`（技能·fisher）

- L6 `title` — 寻戟已就绪

### `skill/fisher/refill.mcfunction`（技能·fisher）

- L6 `title` — 寻戟（冷却 30 秒）

### `skill/halley/auto.mcfunction`（技能·halley）

- L6 `title` — 补给：天堂制造

### `skill/halley/burn.mcfunction`（技能·halley）

- L4 `tellraw` — -高温灼烧-

### `skill/halley/cast.mcfunction`（技能·halley）

- L5 `title` — 天堂制造

### `skill/halley/give_egg.mcfunction`（技能·halley）

- L2 `item-name` — 天堂制造

### `skill/halley/heat_warn.mcfunction`（技能·halley）

- L5 `tellraw` — 温度升高......

### `skill/li_general/refill.mcfunction`（技能·li_general）

- L8 `title` — 换弹完成：2 支箭

### `skill/li_general/return.mcfunction`（技能·li_general）

- L6 `tellraw` — 李将军的 AWP 已归还

### `skill/li_general/steal.mcfunction`（技能·li_general）

- L4 `title` — 这把弓不属于你，已没收
- L7 `tellraw` — 捡走了李将军的 AWP，30 秒后归还

### `skill/li_zhujunze/auto.mcfunction`（技能·li_zhujunze）

- L7 `title` — 补给：iLsacuL +1

### `skill/li_zhujunze/boom5.mcfunction`（技能·li_zhujunze）

- L1 `item-name` — 李朱俊泽

### `skill/li_zhujunze/boom8.mcfunction`（技能·li_zhujunze）

- L1 `item-name` — 李朱俊泽

### `skill/li_zhujunze/cast.mcfunction`（技能·li_zhujunze）

- L7 `title` — iLsacuL 已出现

### `skill/li_zhujunze/give_egg.mcfunction`（技能·li_zhujunze）

- L2 `item-name` — iLsacuLiLsacuL

### `skill/mars/curse.mcfunction`（技能·mars）

- L12 `title` — ！被诅咒了！

### `skill/mars/domain_cast.mcfunction`（技能·mars）

- L4 `tellraw` — 领域展开
- L5 `tellraw` — 地 鸣

### `skill/mars/giant_end.mcfunction`（技能·mars）

- L8 `tellraw` — 地鸣已停止

### `skill/mars/giant_spawn.mcfunction`（技能·mars）

- L2 `item-name` — GIANTcontroller

### `skill/pirate/fire.mcfunction`（技能·pirate）

- L6 `title` — 手炮已射击，换弹冷却 30 秒

### `skill/pirate/give_crossbow.mcfunction`（技能·pirate）

- L2 `item-name` — 手炮

### `skill/pirate/reload.mcfunction`（技能·pirate）

- L2 `title` — 换弹冷却中
- L7 `title` — 手炮已装填
- L11 `title` — 换弹完成

### `skill/pirate/return.mcfunction`（技能·pirate）

- L6 `tellraw` — 海盗的手炮已归还

### `skill/pirate/steal.mcfunction`（技能·pirate）

- L4 `title` — 这把弩不属于你，已没收
- L7 `tellraw` — 捡走了海盗的手炮，30 秒后归还

### `skill/soul/archer_apply.mcfunction`（技能·soul）

- L2 `item-name` — 魂石之箭
- L3 `item-name` — 魂石之弓
- L8 `title` — 魂石·疾射：无限 I 冲击 I（20 秒）

### `skill/soul/bomb_delayed.mcfunction`（技能·soul）

- L8 `title` — 魂石·核弹：第二波已落下

### `skill/soul/bow_expire.mcfunction`（技能·soul）

- L8 `title` — 魂石之弓已消失

### `skill/soul/carson_expire.mcfunction`（技能·soul）

- L5 `title` — 魂石·纵火：5 只暴徒已全部登场

### `skill/soul/cizhi_expire.mcfunction`（技能·soul）

- L4 `title` — 魂石·辞锋已结束

### `skill/soul/earth_apply.mcfunction`（技能·soul）

- L11 `title` — 魂石·万物：4 只生灵将在此集结（2 秒）

### `skill/soul/fisher_expire.mcfunction`（技能·soul）

- L11 `title` — 魂石·激流已结束

### `skill/soul/fisher_open.mcfunction`（技能·soul）

- L2 `tellraw` — 无量空渔

### `skill/soul/ghost_apply.mcfunction`（技能·soul）

- L7 `title` — 魂石·幽影：隐身 20 秒，攻击玩家召唤阴兵

### `skill/soul/give.mcfunction`（技能·soul）

- L18 `item-name` — 战士魂石
- L19 `item-name` — 弓箭手魂石
- L20 `item-name` — 坦克魂石坦克魂石
- L21 `item-name` — 刺客魂石
- L22 `item-name` — 幽灵魂石
- L23 `item-name` — 海盗魂石
- L24 `item-name` — 渔夫魂石
- L25 `item-name` — 僵尸魂石
- L26 `item-name` — 地球魂石
- L27 `item-name` — 李朱俊泽魂石
- L28 `item-name` — 驯兽师魂石
- L29 `item-name` — 太阳魂石
- L30 `item-name` — 水星魂石
- L31 `item-name` — 金星魂石
- L32 `item-name` — 末影人魂石
- L33 `item-name` — 史莱姆魂石
- L34 `item-name` — 火星魂石
- L35 `item-name` — 农夫魂石
- L36 `item-name` — 药剂师魂石
- L37 `item-name` — 纵火狂魂石
- L38 `item-name` — 哈雷彗星魂石
- L39 `item-name` — 烛之武魂石
- L40 `item-name` — 炸弹兵魂石

### `skill/soul/halley_boom.mcfunction`（技能·soul）

- L3 `title` — 天堂制造

### `skill/soul/halley_expire.mcfunction`（技能·soul）

- L4 `title` — 魂石·天堂制造已结束

### `skill/soul/li_apply.mcfunction`（技能·soul）

- L12 `item-name` — iLsacuL
- L14 `title` — 魂石·iLsacuL：召唤一只抗性提升 V 的 iLsacuL

### `skill/soul/mars_expire.mcfunction`（技能·soul）

- L10 `tellraw` — 地鸣已停止
- L11 `title` — 魂石·地鸣已结束

### `skill/soul/mars_spawn.mcfunction`（技能·soul）

- L2 `item-name` — GIANTcontroller

### `skill/soul/pirate_expire.mcfunction`（技能·soul）

- L8 `title` — 大型手炮已消失

### `skill/soul/potion_expire.mcfunction`（技能·soul）

- L8 `title` — 魂石·药剂已消散

### `skill/soul/potion_roll.mcfunction`（技能·soul）

- L16 `item-name` — 迅捷药剂
- L18 `item-name` — 再生药剂
- L20 `item-name` — 跳跃药剂
- L22 `item-name` — 隐匿药剂
- L24 `item-name` — 抗火药水
- L26 `item-name` — 力量药水
- L28 `item-name` — 缓降药水
- L30 `item-name` — 神龟药水
- L32 `item-name` — 虚弱药水
- L34 `item-name` — 缓慢药水
- L36 `item-name` — 伤害药水
- L38 `item-name` — 剧毒药水
- L40 `item-name` — 凋零药水
- L42 `item-name` — 跳跃太高药水
- L44 `item-name` — 吐根酊
- L46 `item-name` — 肌肉松弛剂
- L48 `item-name` — 肾上腺素
- L50 `item-name` — 苯丙胺
- L52 `item-name` — 安乐剂
- L54 `item-name` — 生长激素

### `skill/soul/slime_apply.mcfunction`（技能·soul）

- L11 `title` — 魂石·弹跳：跳跃提升 III + 速度 I + 火箭跳（20 秒）

### `skill/soul/slime_expire.mcfunction`（技能·soul）

- L9 `title` — 魂石·弹跳已结束

### `skill/soul/soul_ep_expire.mcfunction`（技能·soul）

- L7 `bossbar` — □ 红门
- L10 `bossbar` — □ 紫门
- L13 `title` — 魂石·传送已结束

### `skill/soul/sun_apply.mcfunction`（技能·soul）

- L12 `title` — 魂石·日蚀：10 格内其他人失明 10 秒，并被噪音持续干扰 20 秒

### `skill/soul/tamer_apply.mcfunction`（技能·soul）

- L7 `title` — 魂石·兽群：20 秒内每 5 秒一波（狗 + 其他动物）

### `skill/soul/use_assassin.mcfunction`（技能·soul）

- L11 `title` — 魂石·暗袭：速度 II + 隐身 I（20 秒）

### `skill/soul/use_bomb.mcfunction`（技能·soul）

- L14 `title` — 魂石·核弹：10 秒后第二波核弹

### `skill/soul/use_carson.mcfunction`（技能·soul）

- L10 `title` — 魂石·纵火：1 秒内召来 5 只暴徒

### `skill/soul/use_cizhi.mcfunction`（技能·soul）

- L9 `title` — 魂石·辞锋：20 秒内攻击有 20% 几率传送对手

### `skill/soul/use_ep.mcfunction`（技能·soul）

- L3 `item-name` — 魂石·传送枪
- L9 `title` — 魂石·传送：红门 / 紫门（20 秒）

### `skill/soul/use_farm.mcfunction`（技能·soul）

- L20 `tellraw` — 农夫魂石·起义
- L22 `title` — 魂石·起义：召唤 20 血起义领袖

### `skill/soul/use_fisher.mcfunction`（技能·soul）

- L15 `tellraw` — 领域展开
- L24 `title` — 魂石·激流：激流 I 三叉戟（20 秒）

### `skill/soul/use_halley.mcfunction`（技能·soul）

- L9 `title` — 魂石·天堂制造：20 秒内五度加速全场

### `skill/soul/use_mars.mcfunction`（技能·soul）

- L10 `tellraw` — 火星魂石·地鸣
- L30 `title` — 魂石·地鸣：巨人 20 秒

### `skill/soul/use_mercury.mcfunction`（技能·soul）

- L6 `title` — 魂石·极速：20 秒移动速度 +200%

### `skill/soul/use_pirate.mcfunction`（技能·soul）

- L9 `item-name` — 大型手炮
- L16 `title` — 魂石·大型手炮：1 把多重射击手炮 + 3 发炮弹（20 秒）

### `skill/soul/use_potion.mcfunction`（技能·soul）

- L15 `title` — 魂石·药剂：随机 2 瓶药水（20 秒后消失）

### `skill/soul/use_tank.mcfunction`（技能·soul）

- L7 `title` — 魂石·磐石：缓慢 III + 抗性 III（20 秒）

### `skill/soul/use_warrior.mcfunction`（技能·soul）

- L8 `title` — 魂石·战意：力量 I（20 秒）

### `skill/soul/venus_apply.mcfunction`（技能·soul）

- L2 `item-name` — 舔狗
- L9 `title` — 魂石·舔狗：20 秒后自爆

### `skill/soul/zombie_apply.mcfunction`（技能·soul）

- L9 `title` — 魂石·血怒：生命上限 +20、瞬间治疗 I、生命恢复 I（20 秒）

### `skill/soul/zombie_expire.mcfunction`（技能·soul）

- L7 `title` — 魂石·血怒已消散

### `skill/sun/flare_cast.mcfunction`（技能·sun）

- L6 `title` — 太阳耀斑冷却中

### `skill/sun/flare_end.mcfunction`（技能·sun）

- L4 `title` — 信号恢复

### `skill/sun/flare_fire.mcfunction`（技能·sun）

- L10 `tellraw` — 太阳耀斑

### `skill/sun/give_flare.mcfunction`（技能·sun）

- L2 `item-name` — 太阳耀斑

### `skill/sun/give_spot.mcfunction`（技能·sun）

- L2 `item-name` — 太阳黑子

### `skill/sun/pickup.mcfunction`（技能·sun）

- L5 `title` — 换弹冷却中

### `skill/sun/refill.mcfunction`（技能·sun）

- L8 `title` — 日冕物质抛射：换弹完成 3 支箭

### `skill/sun/refill_give_flare.mcfunction`（技能·sun）

- L3 `title` — 太阳耀斑已就绪

### `skill/sun/refill_give_spot.mcfunction`（技能·sun）

- L3 `title` — 太阳黑子已就绪

### `skill/sun/return.mcfunction`（技能·sun）

- L6 `tellraw` — 太阳的弓已归还

### `skill/sun/spot_cast.mcfunction`（技能·sun）

- L6 `title` — 太阳黑子冷却中

### `skill/sun/spot_fire.mcfunction`（技能·sun）

- L9 `tellraw` — 太阳黑子
- L12 `title` — 太阳黑子：40 秒冷却

### `skill/sun/spot_hit.mcfunction`（技能·sun）

- L4 `title` — 太阳黑子：失明 10 秒

### `skill/sun/steal.mcfunction`（技能·sun）

- L4 `title` — 这把弓不属于你，已没收
- L7 `tellraw` — 捡走了太阳的弓，30 秒后归还

### `skill/tainted_alchemist/elixir_fire_jump.mcfunction`（技能·tainted_alchemist）

- L3 `title` — 跳跃太高药水：跳跃提升（5 秒）

### `skill/tainted_alchemist/elixir_fire_poison.mcfunction`（技能·tainted_alchemist）

- L3 `title` — 剧毒药水：剧毒 I（70 秒）

### `skill/tainted_alchemist/elixir_fire_wither.mcfunction`（技能·tainted_alchemist）

- L3 `title` — 凋零药水：凋零 III（30 秒）

### `skill/tainted_alchemist/fire_hurt.mcfunction`（技能·tainted_alchemist）

- L3 `title` — 伤害药水：瞬间伤害 II

### `skill/tainted_alchemist/fire_slow.mcfunction`（技能·tainted_alchemist）

- L3 `title` — 缓慢药水：缓慢 IV（25 秒）

### `skill/tainted_alchemist/fire_weak.mcfunction`（技能·tainted_alchemist）

- L3 `title` — 虚弱药水：虚弱 I（20 秒）

### `skill/tainted_alchemist/give_elixir_jump.mcfunction`（技能·tainted_alchemist）

- L1 `item-name` — 跳跃太高药水

### `skill/tainted_alchemist/give_elixir_poison.mcfunction`（技能·tainted_alchemist）

- L1 `item-name` — 剧毒药水

### `skill/tainted_alchemist/give_elixir_wither.mcfunction`（技能·tainted_alchemist）

- L1 `item-name` — 凋零药水

### `skill/tainted_alchemist/give_hurt.mcfunction`（技能·tainted_alchemist）

- L1 `item-name` — 伤害药水

### `skill/tainted_alchemist/give_slow.mcfunction`（技能·tainted_alchemist）

- L1 `item-name` — 缓慢药水

### `skill/tainted_alchemist/give_weak.mcfunction`（技能·tainted_alchemist）

- L1 `item-name` — 虚弱药水

### `skill/tainted_alchemist/refill_full.mcfunction`（技能·tainted_alchemist）

- L4 `title` — 药剂已补满

### `skill/tainted_archer/core_fire.mcfunction`（技能·tainted_archer）

- L12 `title` — 熔火核心：个炮台进入熔火形态（30 秒）

### `skill/tainted_archer/give_token_core.mcfunction`（技能·tainted_archer）

- L1 `item-name` — 熔火核心

### `skill/tainted_archer/give_token_turret.mcfunction`（技能·tainted_archer）

- L1 `item-name` — 炮台

### `skill/tainted_archer/refill_bow.mcfunction`（技能·tainted_archer）

- L8 `title` — 换弹完成：4 支箭

### `skill/tainted_archer/refill_core.mcfunction`（技能·tainted_archer）

- L6 `title` — 熔火核心已就绪

### `skill/tainted_archer/refill_turret.mcfunction`（技能·tainted_archer）

- L6 `title` — 炮台召唤 +1

### `skill/tainted_archer/return_bow.mcfunction`（技能·tainted_archer）

- L6 `tellraw` — 里·弓箭手的弓已归还

### `skill/tainted_archer/steal_bow.mcfunction`（技能·tainted_archer）

- L4 `title` — 这把弓不属于你，已没收
- L7 `tellraw` — 捡走了里·弓箭手的弓，30 秒后归还

### `skill/tainted_archer/turret_fire.mcfunction`（技能·tainted_archer）

- L31 `title` — 炮台已部署（存在上限 3）

### `skill/tainted_bomber/refill_big.mcfunction`（技能·tainted_bomber）

- L6 `title` — 补给：大炸弹 +1

### `skill/tainted_bomber/refill_nuke.mcfunction`（技能·tainted_bomber）

- L6 `title` — 补给：核弹 +1

### `skill/tainted_bomber/refill_track.mcfunction`（技能·tainted_bomber）

- L6 `title` — 补给：跟踪炸弹 +1

### `skill/tainted_enchanter/end.mcfunction`（技能·tainted_enchanter）

- L1 `tellraw` — 坐杀博徒 已收束

### `skill/tainted_enchanter/fx/fx_a_13.mcfunction`（技能·tainted_enchanter）

- L2 `title` — ★★★ 开 奖 ★★★

### `skill/tainted_enchanter/fx/fx_a_5.mcfunction`（技能·tainted_enchanter）

- L2 `title` — 抽卡中

### `skill/tainted_enchanter/fx/fx_b_10.mcfunction`（技能·tainted_enchanter）

- L2 `title` — 水 晶 共 鸣

### `skill/tainted_enchanter/fx/fx_c_11.mcfunction`（技能·tainted_enchanter）

- L2 `title` — 锁 定

### `skill/tainted_enchanter/fx/fx_c_5.mcfunction`（技能·tainted_enchanter）

- L2 `title` — SCANNING

### `skill/tainted_enchanter/fx/fx_d_14.mcfunction`（技能·tainted_enchanter）

- L2 `title` — 大 当 ？！

### `skill/tainted_enchanter/fx/fx_d_6.mcfunction`（技能·tainted_enchanter）

- L2 `title` — 下 注…

### `skill/tainted_enchanter/give_eggs.mcfunction`（技能·tainted_enchanter）

- L2 `item-lore/item-name` — 单抽右键：受 3 点伤害抽一次与十连共享 1 秒冷却
- L3 `item-lore/item-name` — 十连右键：受 20 点伤害连抽十次与单抽共享 10 秒冷却

### `skill/tainted_enchanter/hud_show.mcfunction`（技能·tainted_enchanter）

- L183 `bossbar` — 抽卡次数
- L184 `bossbar` — 抽卡次数
- L185 `bossbar` — 抽卡次数
- L186 `bossbar` — 抽卡次数
- L187 `bossbar` — 抽卡次数
- L188 `bossbar` — 抽卡次数
- L189 `bossbar` — 抽卡次数
- L190 `bossbar` — 抽卡次数

### `skill/tainted_enchanter/pull_4absorb.mcfunction`（技能·tainted_enchanter）

- L3 `title` — ★★ 伤害吸收 20 点（20 秒）

### `skill/tainted_enchanter/pull_4astro.mcfunction`（技能·tainted_enchanter）

- L4 `title` — ★★ 召唤宇航员

### `skill/tainted_enchanter/pull_4forester.mcfunction`（技能·tainted_enchanter）

- L4 `title` — ★★ 召唤护林员

### `skill/tainted_enchanter/pull_4ghost.mcfunction`（技能·tainted_enchanter）

- L4 `title` — ★★ 召唤阴兵

### `skill/tainted_enchanter/pull_4soul.mcfunction`（技能·tainted_enchanter）

- L3 `title` — ★★ 随机魂石（看背包）

### `skill/tainted_enchanter/pull_charge.mcfunction`（技能·tainted_enchanter）

- L9 `title` — ◆ 蓄力 +0.05 点（剑与甲）
- L12 `title` — ◆ 蓄力 +0.1 点（剑与甲）
- L15 `title` — ◆ 蓄力 +0.15 点（剑与甲）
- L18 `title` — ◆ 蓄力 +0.2 点（剑与甲）

### `skill/tainted_enchanter/pull_jackpot.mcfunction`（技能·tainted_enchanter）

- L7 `title` — ★★★ 续时 60 秒
- L9 `title` — ★★★ 坐杀博徒

### `skill/tainted_enchanter/redraw.mcfunction`（技能·tainted_enchanter）

- L5 `title` — 赌徒之蛋已使用：下一次领域不消耗冷却

### `skill/tainted_enchanter/start.mcfunction`（技能·tainted_enchanter）

- L10 `tellraw` — 领域展开 ・ 坐杀博徒

### `skill/tainted_enchanter/tmp_expire.mcfunction`（技能·tainted_enchanter）

- L5 `title` — 临时强化已结束

### `skill/tainted_farmer/rally_do.mcfunction`（技能·tainted_farmer）

- L5 `title` — 召集农民

### `skill/tainted_farmer/rally_refill.mcfunction`（技能·tainted_farmer）

- L4 `item-name` — 召集农民
- L5 `title` — 召集农民已就绪

### `skill/tainted_farmer/rise_summon.mcfunction`（技能·tainted_farmer）

- L18 `tellraw` — 开始一场起义

### `skill/tainted_fisher/blue_cast.mcfunction`（技能·tainted_fisher）

- L11 `title` — 领域展开冷却中
- L12 `title` — 术式顺转·「苍」冷却中

### `skill/tainted_fisher/blue_start.mcfunction`（技能·tainted_fisher）

- L14 `tellraw` — 位相

### `skill/tainted_fisher/cang_release.mcfunction`（技能·tainted_fisher）

- L3 `tellraw` — 术式顺转「苍」
- L16 `title` — 术式顺转·「苍」：冷却 45 秒

### `skill/tainted_fisher/cang_tick.mcfunction`（技能·tainted_fisher）

- L2 `tellraw` — 黄昏
- L4 `tellraw` — 智慧之瞳

### `skill/tainted_fisher/domain_cast.mcfunction`（技能·tainted_fisher）

- L10 `title` — 领域展开冷却中
- L11 `title` — 术式顺转·「苍」冷却中

### `skill/tainted_fisher/domain_end.mcfunction`（技能·tainted_fisher）

- L4 `tellraw` — 无量空渔已收束
- L11 `title` — 无量空渔已收束：虚弱 I + 缓慢 II 60 秒

### `skill/tainted_fisher/domain_open.mcfunction`（技能·tainted_fisher）

- L2 `tellraw` — 无量空渔
- L12 `title` — 领域展开：无量空渔 60 秒

### `skill/tainted_fisher/domain_start.mcfunction`（技能·tainted_fisher）

- L18 `tellraw` — 领域展开

### `skill/tainted_fisher/give_blue.mcfunction`（技能·tainted_fisher）

- L2 `item-name` — 术式顺转·「苍」

### `skill/tainted_fisher/give_domain.mcfunction`（技能·tainted_fisher）

- L2 `item-name` — 领域展开

### `skill/tainted_fisher/handout.mcfunction`（技能·tainted_fisher）

- L8 `title` — 技能已就绪

### `skill/tainted_tamer/restock1.mcfunction`（技能·tainted_tamer）

- L3 `title` — 召唤蛋已补充

### `skill/tainted_tamer/restock2.mcfunction`（技能·tainted_tamer）

- L2 `title` — 魔物召唤蛋已补充

### `skill/tainted_tamer/start_cd1.mcfunction`（技能·tainted_tamer）

- L7 `title` — 召唤完成（35 秒后补充整组）

### `skill/tainted_tamer/start_cd2.mcfunction`（技能·tainted_tamer）

- L8 `title` — 召唤完成（60 秒后补充整组）

### `skill/tamer/auto.mcfunction`（技能·tamer）

- L9 `title` — 补给：+1 狼蛋

### `skill/tank/cast.mcfunction`（技能·tank）

- L5 `title` — 举盾冷却中

### `skill/tank/expire.mcfunction`（技能·tank）

- L5 `title` — 护盾已消失

### `skill/tank/fire.mcfunction`（技能·tank）

- L10 `title` — 举盾：获得 15 秒护盾

### `skill/tank/give_egg.mcfunction`（技能·tank）

- L2 `item-name` — 举盾举盾

### `skill/tank/handout.mcfunction`（技能·tank）

- L6 `title` — 举盾已就绪

### `skill/venus/arm_cast.mcfunction`（技能·venus）

- L7 `title` — 武装模块冷却中

### `skill/venus/arm_fire.mcfunction`（技能·venus）

- L10 `title` — 武装模块：20 秒
- L12 `title` — 舔狗不在身边

### `skill/venus/bomb_cast.mcfunction`（技能·venus）

- L7 `title` — 自爆模块冷却中

### `skill/venus/bomb_fire.mcfunction`（技能·venus）

- L13 `title` — 自爆模块：舔狗 30 秒后复活
- L15 `title` — 舔狗不在身边

### `skill/venus/chill_cast.mcfunction`（技能·venus）

- L8 `title` — 制冷模块冷却中

### `skill/venus/chill_fire.mcfunction`（技能·venus）

- L10 `title` — 制冷模块：冷气 10 秒
- L12 `title` — 舔狗不在身边

### `skill/venus/dog_respawn.mcfunction`（技能·venus）

- L6 `title` — 舔狗已复活

### `skill/venus/give_arm.mcfunction`（技能·venus）

- L1 `item-name` — 武装模块
- L2 `title` — 武装模块已就绪

### `skill/venus/give_bomb.mcfunction`（技能·venus）

- L1 `item-name` — 自爆模块
- L2 `title` — 自爆模块已就绪

### `skill/venus/give_chill.mcfunction`（技能·venus）

- L1 `item-name` — 制冷模块
- L2 `title` — 制冷模块已就绪

### `skill/werewolf/auto.mcfunction`（技能·werewolf）

- L9 `title` — 补给：+1 嗅闻令牌

### `skill/werewolf/feed.mcfunction`（技能·werewolf）

- L5 `title` — 猎杀：+5 饱食 +10 饱和，10 秒力量 I

### `skill/werewolf/fire.mcfunction`（技能·werewolf）

- L8 `title` — 嗅闻：5 秒速度 I，猎物全体发光

### `skill/werewolf/give_egg.mcfunction`（技能·werewolf）

- L2 `item-name` — 嗅闻

### `skill/zhanshishi/give_boom.mcfunction`（技能·zhanshishi）

- L2 `item-name` — 爆炸陷阱
- L3 `item-name` — 爆炸陷阱
- L4 `item-name` — 爆炸陷阱
- L5 `item-name` — 爆炸陷阱
- L6 `item-name` — 爆炸陷阱
- L7 `item-name` — 爆炸陷阱

### `skill/zhanshishi/give_float.mcfunction`（技能·zhanshishi）

- L2 `item-name` — 漂浮陷阱
- L3 `item-name` — 漂浮陷阱
- L4 `item-name` — 漂浮陷阱
- L5 `item-name` — 漂浮陷阱
- L6 `item-name` — 漂浮陷阱
- L7 `item-name` — 漂浮陷阱

### `skill/zhanshishi/give_hook.mcfunction`（技能·zhanshishi）

- L2 `item-name` — 这是个陷阱！
- L3 `item-name` — 这是个陷阱！
- L4 `item-name` — 这是个陷阱！
- L5 `item-name` — 这是个陷阱！
- L6 `item-name` — 这是个陷阱！
- L7 `item-name` — 这是个陷阱！

### `skill/zhanshishi/give_poison.mcfunction`（技能·zhanshishi）

- L2 `item-name` — 猛毒陷阱
- L3 `item-name` — 猛毒陷阱
- L4 `item-name` — 猛毒陷阱
- L5 `item-name` — 猛毒陷阱
- L6 `item-name` — 猛毒陷阱
- L7 `item-name` — 猛毒陷阱

### `skill/zhanshishi/give_worm.mcfunction`（技能·zhanshishi）

- L2 `item-name` — 蠹虫陷阱
- L3 `item-name` — 蠹虫陷阱
- L4 `item-name` — 蠹虫陷阱
- L5 `item-name` — 蠹虫陷阱
- L6 `item-name` — 蠹虫陷阱
- L7 `item-name` — 蠹虫陷阱

### `skill/zhanshishi/refill_float.mcfunction`（技能·zhanshishi）

- L6 `title` — 补给：漂浮陷阱

### `skill/zhanshishi/refill_hook.mcfunction`（技能·zhanshishi）

- L14 `title` — 补给：这是个陷阱！

### `skill/zhanshishi/refill_worm.mcfunction`（技能·zhanshishi）

- L14 `title` — 补给：蠹虫陷阱

### `skill/zhanshishi/trigger_boom.mcfunction`（技能·zhanshishi）

- L9 `title` — 轰！

### `skill/zhanshishi/trigger_float.mcfunction`（技能·zhanshishi）

- L9 `title` — 踩中了漂浮陷阱！

### `skill/zhanshishi/trigger_hook.mcfunction`（技能·zhanshishi）

- L10 `title` — 踩中了绊索陷阱！

### `skill/zhanshishi/trigger_poison.mcfunction`（技能·zhanshishi）

- L11 `title` — 踩中了猛毒陷阱！

### `skill/zhanshishi/trigger_worm.mcfunction`（技能·zhanshishi）

- L8 `item-name` — 陷阱虫
- L18 `title` — 踩中了蠹虫陷阱！

### `skill/zhuzhiwu/cizhi_cast.mcfunction`（技能·zhuzhiwu）

- L9 `title` — 辞令：攻击 -4 / 攻速 x10 / 护甲 +10 / 韧性 +10（10 秒）

### `skill/zhuzhiwu/give_token.mcfunction`（技能·zhuzhiwu）

- L2 `item-lore/item-name` — 辞令右键使用：10 秒 辞令状态

### `skill/zhuzhiwu/refill.mcfunction`（技能·zhuzhiwu）

- L6 `title` — 补给：辞令

### `summon/bomber_big.mcfunction`（summon）

- L2 `item-name` — 大炸弹

### `summon/bomber_fake.mcfunction`（summon）

- L2 `item-name` — 核弹

### `summon/bomber_nuke.mcfunction`（summon）

- L2 `item-name` — 核弹

### `summon/bomber_nuke_warn.mcfunction`（summon）

- L2 `tellraw` — 核弹将在5秒后爆炸

### `summon/bomber_small.mcfunction`（summon）

- L2 `item-name` — 小炸弹

### `summon/bomber_track.mcfunction`（summon）

- L2 `item-name` — 跟踪炸弹跟踪炸弹

### `summon/burger_beast.mcfunction`（summon）

- L6 `item-name` — 汉堡兽

### `summon/earth_ascend.mcfunction`（summon）

- L2 `item-name` — 超凡升天

### `summon/earth_astronaut.mcfunction`（summon）

- L2 `item-name` — 宇航员

### `summon/earth_atrain.mcfunction`（summon）

- L5 `item-name` — 火车头

### `summon/earth_axe.mcfunction`（summon）

- L2 `item-name` — 斧头哥

### `summon/earth_boatman_wet.mcfunction`（summon）

- L2 `item-name` — 船夫

### `summon/earth_brick_fire.mcfunction`（summon）

- L2 `item-name` — 板砖哥

### `summon/earth_brick_knockback.mcfunction`（summon）

- L2 `item-name` — 板砖哥

### `summon/earth_dispenser.mcfunction`（summon）

- L2 `item-name` — 发射器

### `summon/earth_disruptor.mcfunction`（summon）

- L2 `item-name` — 扰动者

### `summon/earth_dominion.mcfunction`（summon）

- L5 `item-name` — 内卫烟火之心

### `summon/earth_explainer.mcfunction`（summon）

- L5 `item-name` — 讲解石

### `summon/earth_farmer.mcfunction`（summon）

- L2 `item-name` — 农民

### `summon/earth_fisher1.mcfunction`（summon）

- L2 `item-name` — 渔夫

### `summon/earth_fisher2.mcfunction`（summon）

- L2 `item-name` — 渔夫

### `summon/earth_forester.mcfunction`（summon）

- L2 `item-name` — 护林员

### `summon/earth_gatherer.mcfunction`（summon）

- L7 `item-name` — 集合者

### `summon/earth_ghost_minion.mcfunction`（summon）

- L2 `item-name` — 阴兵

### `summon/earth_grass.mcfunction`（summon）

- L2 `item-name` — 可疑草丛

### `summon/earth_grass_pop.mcfunction`（summon）

- L4 `item-name` — 小僵尸
- L5 `item-name` — 小僵尸

### `summon/earth_hacker.mcfunction`（summon）

- L2 `item-name` — 黑客

### `summon/earth_hacker_death.mcfunction`（summon）

- L3 `tellraw` — 低调的黑客有多可怕

### `summon/earth_hogrider.mcfunction`（summon）

- L5 `item-name` — 野猪骑士的猪野猪骑士

### `summon/earth_hydrator.mcfunction`（summon）

- L5 `item-name` — 佩

### `summon/earth_ilsacul.mcfunction`（summon）

- L2 `item-name` — iLsacuL

### `summon/earth_leaker.mcfunction`（summon）

- L5 `item-name` — 安德烈·尼古拉耶维奇·索科洛夫
- L6 `item-name` — 叶卡捷琳娜·德米特里耶夫娜·库兹涅佐娃
- L7 `item-name` — 伊戈尔·谢尔盖耶维奇·波波夫

### `summon/earth_mercury.mcfunction`（summon）

- L2 `item-name` — 水星

### `summon/earth_minecart.mcfunction`（summon）

- L9 `item-name` — 矿车矿车

### `summon/earth_minecart_plain.mcfunction`（summon）

- L6 `item-name` — 矿车矿车

### `summon/earth_qin.mcfunction`（summon）

- L2 `item-name` — 秦始皇

### `summon/earth_retainer.mcfunction`（summon）

- L2 `item-name` — 随从

### `summon/earth_sheep.mcfunction`（summon）

- L2 `item-name` — Sheepass

### `summon/earth_skater.mcfunction`（summon）

- L6 `item-name` — 滑冰者蓝色的生鱼

### `summon/earth_stone.mcfunction`（summon）

- L2 `item-name` — MC石头

### `summon/earth_target.mcfunction`（summon）

- L2 `item-name` — 靶子

### `summon/earth_threshold.mcfunction`（summon）

- L4 `item-name` — 门槛哥

### `summon/earth_tracker_bomb.mcfunction`（summon）

- L5 `item-name` — 跟踪炸弹

### `summon/earth_turret.mcfunction`（summon）

- L2 `item-name` — 炮台

### `summon/ghost_minion.mcfunction`（summon）

- L2 `item-name` — 阴兵

### `summon/ghost_minion_pair.mcfunction`（summon）

- L29 `title` — 阴兵已现（20 秒）

### `summon/li_pig_copy.mcfunction`（summon）

- L2 `item-name` — iLsacuL
- L3 `item-name` — iLsacuL

### `summon/pluto_parrot.mcfunction`（summon）

- L2 `item-name` — 冥王星

### `summon/soul_farm_leader.mcfunction`（summon）

- L2 `item-name` — 农民起义领袖

### `summon/tainted_farmer_leader.mcfunction`（summon）

- L2 `item-name` — 农民起义领袖

### `summon/tainted_farmer_stone.mcfunction`（summon）

- L2 `item-name` — 农民

### `summon/tainted_farmer_wood.mcfunction`（summon）

- L2 `item-name` — 农民

### `summon/trap_worm.mcfunction`（summon）

- L2 `item-name` — 陷阱虫

### `summon/turret.mcfunction`（summon）

- L1 `item-name` — 炮台

### `summon/venus_dog.mcfunction`（summon）

- L2 `item-name` — 舔狗

### `summon/zombie_iron_armor.mcfunction`（summon）

- L2 `item-name` — 铁套僵尸

### `summon/zombie_iron_helmet.mcfunction`（summon）

- L4 `item-name` — 铁头盔僵尸

### `tick/life.mcfunction`（tick）

- L7 `title` — 手炮换弹已就绪
