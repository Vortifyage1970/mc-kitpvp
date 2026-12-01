# 玩家可见文本 · 逐行全量


## `debug/build.mcfunction`

- L15 `title`（生成） — 
- L16 `title`（生成） — 建造模式
- L17 `title`（生成） — 创造 / 已退出游戏统计

## `debug/dummy.mcfunction`

- L2 `item-name`（生成） — 训练假人
- L5 `tellraw`（生成） — [debug]已在身旁生成训练假人（30 血铁套僵尸）

## `debug/dummy_clear.mcfunction`

- L3 `tellraw`（生成） — [debug]训练假人已清理

## `debug/force_reset.mcfunction`

- L5 `tellraw`（生成） — [debug]已强制重置：倒计时作废，回大厅。

## `debug/force_start.mcfunction`

- L3 `title`（生成） — 
- L4 `title`（生成） — 请先开启 debug 模式
- L5 `tellraw`（生成） — [debug] 先执行 /function kitpvp:debug/on
- L14 `tellraw`（生成） — [debug]没有已准备的玩家：先右键准备钓竿（未选职业会提示去选）
- L15 `tellraw`（生成） — [debug]强制开局：已准备的玩家已全部参战
- L27 `title`（生成） — 
- L28 `title`（生成） — [debug] 开局
- L29 `title`（生成） — 只传送已准备的玩家

## `debug/music.mcfunction`

- L1 `tellraw`（生成） — ═══ 点歌（debug） ═══
- L2 `tellraw`（生成） — [雨爱]播内置的《雨爱》（音符盒，114 个事件）
- L3 `tellraw`（生成） — [ISOxo - 非人类]MVP 凯歌（Queen 胜利时的那首）
- L4 `tellraw`（生成） — [伊邪那岐]MVP 凯歌（Vortifyage1970 胜利时的那首）
- L5 `tellraw`（生成） — [Winning]默认 MVP 凯歌（Laura Shigihara - Winning）
- L6 `tellraw`（生成） — [The Rumbling]地鸣（1:29）
- L7 `tellraw`（生成） — [ 停止全部 ]停掉所有正在放的曲子
- L8 `tellraw`（生成） — [ 返回 ]回到 debug 菜单

## `debug/music_rumbling.mcfunction`

- L4 `tellraw`（生成） — [音乐] The Rumbling

## `debug/notch_mode.mcfunction`

- L11 `tellraw`（生成） — [debug]Notch 模式：已开启（饱和 I + 生命恢复 X + 攻击伤害 +10，再点一次关闭）。
- L17 `tellraw`（生成） — [debug]Notch 模式：已关闭。

## `debug/off.mcfunction`

- L11 `tellraw`（生成） — [debug]已关闭，自动结算恢复。

## `debug/on.mcfunction`

- L5 `tellraw`（生成） — [debug]已开启：单人开局不会自动判胜；自动结算停用。
- L6 `tellraw`（生成） — ▶ force_start
- L7 `tellraw`（生成） — ▶ play
- L8 `tellraw`（生成） — ▶ build
- L9 `tellraw`（生成） — ▶ status
- L10 `tellraw`（生成） — ▶ music
- L11 `tellraw`（生成） — ▶ dummy正前方 3 格生成 200 血铁套僵尸（训练假人）
- L12 `tellraw`（生成） — ▶ dummy_clear清掉所有训练假人
- L13 `tellraw`（生成） — ▶ notch_mode
- L14 `tellraw`（生成） — ▶ force_reset
- L15 `tellraw`（生成） — ▶ sudden_death
- L16 `tellraw`（生成） — ▶ soul_stone_give
- L17 `tellraw`（生成） — ▶ suicide
- L18 `tellraw`（生成） — ▶ off

## `debug/play.mcfunction`

- L18 `title`（生成） — 
- L19 `title`（生成） — 游玩模式
- L20 `title`（生成） — 请先选职业

## `debug/status.mcfunction`

- L1 `tellraw`（生成） — ═══════ 我的状态 ═══════
- L2 `tellraw`（生成） — 职业ID:命数:存活:
- L3 `tellraw`（生成） — 冷却:第二冷却:
- L4 `tellraw`（生成） — 击杀:死亡:
- L5 `tellraw`（生成） — 无敌剩余:死亡检测:
- L6 `tellraw`（生成） — 全局 state:幸存者:地图ID:倒计时:debug:
- L7 `tellraw`（生成） — 标签:
- L8 `tellraw`（生成） — 

## `debug/suicide.mcfunction`

- L3 `tellraw`（生成） — [debug]已自杀：按正常死亡结算（扣命 / 进旁观判定）。

## `game/end.mcfunction`

- L15 `title` — 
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

## `game/li_purge_verify.mcfunction`

- L8 `tellraw` — [警告]iLsacuL / 狼 未能完全清除，请检查未加载区块

## `game/reset.mcfunction`

- L53 `bossbar` — □ 橙门
- L56 `bossbar` — □ 蓝门
- L59 `bossbar` — □ 红门
- L62 `bossbar` — □ 紫门
- L83 `tellraw` — [系统]本局已重置，回到主大厅

## `game/start.mcfunction`

- L5 `tellraw` — 需要至少 2 名已选职业的玩家才能开始

## `game/start_impl.mcfunction`

- L62 `title` — 
- L63 `title` — 游戏开始

## `game/sudden_death_start.mcfunction`

- L2 `tellraw` — 8 分钟已到，进入突然死亡！

## `game/timer_tick.mcfunction`

- L9 `title` — 距突然死亡还有 4 分钟
- L10 `title` — 距突然死亡还有 3 分钟
- L11 `title` — 距突然死亡还有 2 分钟
- L12 `title` — 距突然死亡还有 1 分钟

## `kit/alchemist.mcfunction`

- L21 `tellraw` — 已选择药剂师

## `kit/archer.mcfunction`

- L19 `tellraw` — 已选择弓箭手

## `kit/arsonist.mcfunction`

- L10 `item-name` — 
- L19 `item-name` — 燃烧瓶
- L20 `tellraw` — 已选择纵火狂

## `kit/assassin.mcfunction`

- L21 `tellraw` — 已选择刺客

## `kit/bomber.mcfunction`

- L32 `tellraw` — 已选择炸弹兵

## `kit/burger.mcfunction`

- L22 `tellraw` — 已选择汉堡小子

## `kit/chaos.mcfunction`

- L17 `item-lore/item-name` — 混沌重铸右键：清掉手上的武器，随机重铸一把（冷却 30 秒）
- L18 `tellraw` — 已选择混沌战士

## `kit/chaos_archer.mcfunction`

- L11 `item-name` — 
- L14 `item-name` — 
- L21 `tellraw` — 已选择混沌弓箭手

## `kit/civil.mcfunction`

- L13 `item-name` — 
- L32 `tellraw` — 已选择文明小子

## `kit/earth.mcfunction`

- L24 `tellraw` — 已选择地球

## `kit/enchanter.mcfunction`

- L17 `item-lore/item-name` — 《神学大全》主手：-35% 移速、+1 攻击力、生命恢复 I副手：-10% 移速（升级速度减半）拿着它才会成长：附近越多人升得越快
- L41 `tellraw` — 已选择附魔师
- L42 `tellraw` — 拿《神学大全》才会成长：6 格有人 15 秒 / 14 格有人 25 秒 / 其余 40 秒升 1 级（副手翻倍）
- L43 `tellraw` — 1~9 级每级五件一起升；满 9 级后每级随机一件 +1

## `kit/enderman.mcfunction`

- L19 `tellraw` — 已选择末影人

## `kit/farmer.mcfunction`

- L14 `item-name` — 
- L18 `tellraw` — 已选择农夫

## `kit/fisher.mcfunction`

- L7 `item-name` — 
- L9 `item-name` — 
- L10 `item-name` — 
- L13 `item-name` — 
- L21 `tellraw` — 已选择渔夫

## `kit/ghost.mcfunction`

- L8 `item-name` — 
- L16 `tellraw` — 已选择幽灵

## `kit/halley.mcfunction`

- L14 `item-name` — 
- L30 `tellraw` — 已选择哈雷彗星

## `kit/info/alchemist.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：药剂师
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：用多种药水强化肉体的调配家
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：绿色皮革头盔
- L9 `tellraw`（生成） — │ 胸甲：铁胸甲
- L10 `tellraw`（生成） — │ 护腿：绿色皮革护腿
- L11 `tellraw`（生成） — │ 靴子：绿色皮革靴子
- L12 `item-name/tellraw`（生成） — │ 物品：迅捷药剂再生药剂跳跃药剂隐匿药剂抗火药水力量药水缓降药水神龟药水熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：药剂投掷—— 右键投出四瓶之一：速度III/ 再生II/ 隐身I各秒，跳跃提升X秒；投出一瓶，其余同时收走
- L15 `tellraw`（生成） — │ 技能冷却：秒（补满一套）
- L16 `tellraw`（生成） — │ 技能：本命秘药—— 右键饮下四瓶之一：抗火分钟 / 力量I秒 / 缓降秒 / 神龟（缓慢IV+ 抗性III秒；每条命一次
- L17 `tellraw`（生成） — │ 技能冷却：每条命一次（死亡重生后补满）
- L18 `tellraw`（生成） — │ 命数：
- L19 `tellraw`（生成） — 
- L20 `tellraw`（生成） — [ 确认选择 ]以药剂师参战[ 返回 ]回到主大厅菜单

## `kit/info/archer.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：弓箭手
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：远程消耗的射手
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲
- L10 `tellraw`（生成） — │ 护腿：铁护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子
- L12 `tellraw`（生成） — │ 物品：弓箭 x熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：换弹—— 丢出弓再捡回，箭数重置为
- L15 `tellraw`（生成） — │ 技能冷却：无（拾取即重置）
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以弓箭手参战[ 返回 ]回到主大厅菜单

## `kit/info/arsonist.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：纵火狂
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：把战场烧成灰烬的纵火者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：火焰附加II
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（红色，火焰保护III
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（红色，火焰保护III
- L10 `tellraw`（生成） — │ 护腿：铁护腿（护甲，火焰保护III
- L11 `tellraw`（生成） — │ 靴子：铁靴子（火焰保护III
- L12 `tellraw`（生成） — │ 物品：打火石熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：燃烧瓶—— 投掷喷溅药水，落地生成x火焰，秒内无法手动熄灭
- L15 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以纵火狂参战[ 返回 ]回到主大厅菜单

## `kit/info/assassin.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：刺客
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：高速突进的暗杀者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：钻石剑
单次伤害：攻击速度：附魔：锋利I
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（黑色）
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（黑色）
- L10 `tellraw`（生成） — │ 护腿：皮革护腿（黑色）
- L11 `tellraw`（生成） — │ 靴子：皮革靴子（黑色）
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：永久 速度I
- L14 `tellraw`（生成） — │ 技能：隐匿—— 右键「隐匿」：秒隐身 + 速度III
- L15 `tellraw`（生成） — │ 技能冷却：秒
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以刺客参战[ 返回 ]回到主大厅菜单

## `kit/info/bomber.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：炸弹兵
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：以巧妙爆炸致命打击的破坏者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：木剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔
- L9 `tellraw`（生成） — │ 胸甲：鲜红皮革胸甲
- L10 `tellraw`（生成） — │ 护腿：鲜红皮革护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子（爆炸保护V
- L12 `tellraw`（生成） — │ 物品：小炸弹大炸弹 x假核弹跟踪炸弹核弹 x熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：小炸弹—— 在落点召唤瞬爆苦力怕（爆炸半径
- L15 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L16 `tellraw`（生成） — │ 技能：大炸弹—— 在落点召唤秒后爆炸的苦力怕（半径
- L17 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L18 `tellraw`（生成） — │ 技能：假核弹—— 外观 / 提示 / 血量与核弹完全相同，只有爆炸半径是—— 纯唬人
- L19 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L20 `tellraw`（生成） — │ 技能：跟踪炸弹—— 在落点召唤隐形小僵尸骑着的苦力怕，秒后爆（半径
- L21 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L22 `tellraw`（生成） — │ 技能：核弹—— 在落点召唤秒后爆炸的核弹（半径血），全体聊天栏黄字提示；一次性枚，不补货
- L23 `tellraw`（生成） — │ 技能冷却：无（用一枚少一枚）
- L24 `tellraw`（生成） — │ 命数：
- L25 `tellraw`（生成） — 
- L26 `tellraw`（生成） — [ 确认选择 ]以炸弹兵参战[ 返回 ]回到主大厅菜单

## `kit/info/burger.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：汉堡小子
- L3 `tellraw`（生成） — │ 分类：抽象
- L4 `tellraw`（生成） — │ 简介：制作汉堡兽摧毁一切之人
- L5 `tellraw`（生成） — │ 武器单次伤害：（金剑）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：（空）
- L9 `tellraw`（生成） — │ 胸甲：金胸甲
- L10 `tellraw`（生成） — │ 护腿：（空）
- L11 `tellraw`（生成） — │ 靴子：金靴子
- L12 `tellraw`（生成） — │ 物品：熟鸡肉 x
- L13 `tellraw`（生成） — │ 技能：汉堡兽—— 按住 Shift 蓄力，进度显示在上方进度条；每满秒一声提示音，蓄到秒全场提示，蓄满秒在随机存活玩家处召唤汉堡兽（血、免疫击退、抗性 V、跳跃提升 VI、超高攻击，敌对所有玩家）
- L14 `tellraw`（生成） — │ 命数：
- L15 `tellraw`（生成） — 
- L16 `tellraw`（生成） — [ 确认选择 ]以汉堡小子参战[ 返回 ]回到抽象列表

## `kit/info/chaos.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：混沌战士
- L3 `tellraw`（生成） — │ 分类：经典（混沌）
- L4 `tellraw`（生成） — │ 简介：使一切陷入无法挽回的罪人
- L5 `tellraw`（生成） — │ 武器单次伤害：随武器（悬停查看详情）武器：种耗材，一把一把换
单次伤害：（看手上这把）
耐久：次
附魔与被动：每把自带
- L6 `tellraw`（生成） — │ 武器攻击速度：随武器
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔
- L9 `tellraw`（生成） — │ 胸甲：锁链胸甲
- L10 `tellraw`（生成） — │ 护腿：锁链护腿（护甲值
- L11 `tellraw`（生成） — │ 靴子：锁链靴子
- L12 `tellraw`（生成） — │ 物品：熟牛排 x一把会碎的武器（19 种之一）「混沌重铸」望远镜
- L13 `tellraw`（生成） — │ 被动：手里永远只有一把。它用得很快，用尽的一瞬就换成下一把——不会空手，也不会重复。
- L14 `tellraw`（生成） — │ 技能：碎刃重铸—— 每把武器次：近战命中、射箭、放弩、掷三叉戟都算一次；用尽即清除并随机换上下一把
- L15 `tellraw`（生成） — │ 技能：混沌重铸—— 右键「混沌重铸」望远镜：立即清掉手上的武器、随机重铸一把（冷却秒）
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以混沌战士参战[ 返回 ]回到主大厅菜单

## `kit/info/chaos_archer.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：混沌弓箭手
- L3 `tellraw`（生成） — │ 分类：经典（混沌）
- L4 `tellraw`（生成） — │ 简介：倾泻魔法弹药的神射手
- L5 `tellraw`（生成） — │ 武器单次伤害：（弓，锋利IV近战）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（蓝紫）
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（蓝紫）
- L10 `tellraw`（生成） — │ 护腿：无
- L11 `tellraw`（生成） — │ 靴子：无
- L12 `tellraw`（生成） — │ 物品：弓（Unbreakable，力量I+ 锋利IV胡萝卜 x魔法箭（每射一箭随机装填一支）
- L13 `tellraw`（生成） — │ 技能：魔法箭—— 每射出一箭立即随机装填下一支：夜视 / 漂浮 / 隐身 / 抗性 / 跳跃 / 凋零 / 速度 / 反胃 / 缓慢 / 光灵 / 虚弱 / 瞬间治疗 / 瞬间伤害 / 力量 / 中毒 / 生命恢复 / 缓降
- L14 `tellraw`（生成） — │ 被动：没有近战武器 —— 弓本身吃锋利 IV，可以当近战用；持弓时移动速度 -50%
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以混沌弓箭手参战[ 返回 ]回到主大厅菜单

## `kit/info/civil.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：文明小子
- L3 `tellraw`（生成） — │ 分类：抽象
- L4 `tellraw`（生成） — │ 简介：惩奸除恶的板砖美猴王
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：木棍
单次伤害：攻击速度：附魔：锋利V
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 总护甲韧性：
- L9 `tellraw`（生成） — │ 头盔：高饱和绿皮革头盔
- L10 `tellraw`（生成） — │ 胸甲：铁胸甲
- L11 `tellraw`（生成） — │ 护腿：锁链护腿
- L12 `tellraw`（生成） — │ 靴子：钻石靴子
- L13 `item-name/tellraw`（生成） — │ 物品：红砖（击退II口水 x恶魔形态令牌熟牛排 x
- L14 `tellraw`（生成） — │ 被动：
- L15 `tellraw`（生成） — │ 技能：口水—— 右键投出口水：落地时格内的玩家（含投掷者）获得反胃II秒；持有上限瓶，每秒补瓶
- L16 `tellraw`（生成） — │ 技能冷却：补货秒瓶（投出即开始计时，计时中再投不重置）
- L17 `tellraw`（生成） — │ 技能：恶魔形态—— 右键「恶魔形态」令牌：秒内口水整套换成恶魔口水（反胃II秒 + 力量秒）；主武器换成烈焰棒（锋利V+ 火焰附加I），红砖换成恶魔板砖（击退III）；永久失去锁链护腿
- L18 `tellraw`（生成） — │ 技能冷却：秒（持续秒）
- L19 `tellraw`（生成） — │ 命数：
- L20 `tellraw`（生成） — 
- L21 `tellraw`（生成） — [ 确认选择 ]以文明小子参战[ 返回 ]回到主大厅菜单

## `kit/info/earth.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：地球
- L3 `tellraw`（生成） — │ 分类：星象
- L4 `tellraw`（生成） — │ 简介：围绕地球的职业
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：工作台
单次伤害：攻击速度：附魔：锋利III
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 总护甲韧性：
- L9 `tellraw`（生成） — │ 头盔：铁头盔
- L10 `tellraw`（生成） — │ 胸甲：高饱和蓝皮革胸甲（荆棘II
- L11 `tellraw`（生成） — │ 护腿：钻石护腿
- L12 `tellraw`（生成） — │ 靴子：铁靴子
- L13 `tellraw`（生成） — │ 物品：召唤生灵 x熟猪排 x
- L14 `tellraw`（生成） — │ 被动：
- L15 `tellraw`（生成） — │ 技能：召唤生灵—— 右键投出召唤蛋，随机召来一只友善生灵（种）；上限个
- L16 `tellraw`（生成） — │ 技能冷却：秒补个
- L17 `tellraw`（生成） — │ 命数：
- L18 `tellraw`（生成） — 
- L19 `tellraw`（生成） — [ 确认选择 ]以地球参战[ 返回 ]回到主大厅菜单

## `kit/info/enchanter.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：附魔师
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：打人涨剑、挨打涨甲，靠附魔追平战士
- L5 `tellraw`（生成） — │ 武器单次伤害：（开局，之后靠锋利成长）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：金头盔
- L9 `tellraw`（生成） — │ 胸甲：金胸甲
- L10 `tellraw`（生成） — │ 护腿：金护腿
- L11 `tellraw`（生成） — │ 靴子：金靴子
- L12 `tellraw`（生成） — │ 物品：熟牛肉 x、《神学大全》
- L13 `tellraw`（生成） — │ 被动：只有拿《神学大全》才会成长（大厅不生效）
- L14 `tellraw`（生成） — │ 书·主手：移速 -35%、攻击力 +1、每 2 秒生命恢复 I
- L15 `tellraw`（生成） — │ 书·副手：移速 -10%；升级所需时间翻倍
- L16 `tellraw`（生成） — │ 升级速度：附近 6 格有人 15 秒 / 14 格有人 25 秒 / 其余 40 秒 升 1 级
- L17 `tellraw`（生成） — │ 等级：1~9 级每级剑+四甲一起升；满 9 级后每级随机一件 +1；剑附魔排队，金剑拿在手上才附上
- L18 `tellraw`（生成） — │ 命数：
- L19 `tellraw`（生成） — 
- L20 `tellraw`（生成） — [ 确认选择 ]以附魔师参战[ 返回 ]回到主大厅菜单

## `kit/info/enderman.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：末影人
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：瞬移作战的远程刺客
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：铁剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（紫罗兰）
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（紫罗兰）
- L10 `tellraw`（生成） — │ 护腿：铁护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子（摔落保护III
- L12 `tellraw`（生成） — │ 物品：紫颂果 x末影珍珠 x熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：末影珍珠—— 投出后自动补货，每秒颗、上限颗
- L15 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以末影人参战[ 返回 ]回到主大厅菜单

## `kit/info/farmer.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：农夫
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：收获耕种果实的劳作者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：铁锄
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔
- L9 `tellraw`（生成） — │ 胸甲：铁胸甲
- L10 `tellraw`（生成） — │ 护腿：皮革护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子
- L12 `tellraw`（生成） — │ 物品：工作台 x熟牛排 x
- L13 `tellraw`（生成） — │ 被动：耕地或锄头命中：速度 II + 急迫 I秒，并得个麦种；种下麦种：得个小麦；吃下面包：生命恢复 II + 抗性提升 II 各秒
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以农夫参战[ 返回 ]回到主大厅菜单

## `kit/info/fisher.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：渔夫
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：以三叉戟与水流作战的猎手
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：三叉戟
单次伤害：攻击速度：附魔：忠诚II
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（护甲
- L9 `tellraw`（生成） — │ 胸甲：鞘翅（保护IV，无护甲值）
- L10 `tellraw`（生成） — │ 护腿：皮革护腿（护甲
- L11 `tellraw`（生成） — │ 靴子：皮革靴子（护甲，深海探索者III
- L12 `tellraw`（生成） — │ 物品：鱼竿（击退I水桶熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：寻回三叉戟—— 右键「寻戟」：找回三叉戟（离手秒后）
- L15 `tellraw`（生成） — │ 技能冷却：秒
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以渔夫参战[ 返回 ]回到主大厅菜单

## `kit/info/ghost.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：幽灵
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：只有一次生命，靠速度与隐身周旋的潜行者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：金斧
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：玩家头颅（保护V
- L9 `tellraw`（生成） — │ 胸甲：金胸甲
- L10 `tellraw`（生成） — │ 护腿：无
- L11 `tellraw`（生成） — │ 靴子：无
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：永久 速度I+ 隐身I；受到伤害时发光秒
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以幽灵参战[ 返回 ]回到主大厅菜单

## `kit/info/halley.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：哈雷彗星
- L3 `tellraw`（生成） — │ 分类：星象
- L4 `tellraw`（生成） — │ 简介：号令极速掌控全体的高温彗星
- L5 `tellraw`（生成） — │ 武器单次伤害：（铁剑）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：钻石头盔
- L9 `tellraw`（生成） — │ 胸甲：金胸甲
- L10 `tellraw`（生成） — │ 护腿：金护腿
- L11 `tellraw`（生成） — │ 靴子：钻石靴子（护甲 +1，韧性 +2）
- L12 `item-name/tellraw`（生成） — │ 物品：金胡萝卜 x「天堂制造」令牌
- L13 `tellraw`（生成） — │ 技能：天堂制造—— 右键令牌：所有参战玩家获得速度，持续秒；上限枚，每秒补枚
- L14 `tellraw`（生成） — │ 被动：温度升高—— 每秒在聊天栏提示「温度升高......」，秒后受到瞬间伤害II
- L15 `tellraw`（生成） — │ 被动：临界加速格内有玩家时，自身获得速度II与发光
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以哈雷彗星参战[ 返回 ]回到主大厅菜单

## `kit/info/li_zhujunze.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：李朱俊泽
- L3 `tellraw`（生成） — │ 分类：抽象
- L4 `tellraw`（生成） — │ 简介：围绕李朱俊泽的职业
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：大将军
单次伤害：攻击速度：附魔：亡灵杀手V、节肢杀手V
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：玩家头颅（爆炸保护，护甲，韧性
- L9 `tellraw`（生成） — │ 胸甲：无
- L10 `tellraw`（生成） — │ 护腿：无
- L11 `tellraw`（生成） — │ 靴子：无
- L12 `tellraw`（生成） — │ 物品：iLsacuL 蛋 x熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：召唤 iLsacuL—— 右键放出一只 iLsacuL（血、不消失）；上限个
- L15 `tellraw`（生成） — │ 技能冷却：补货秒个
- L16 `tellraw`（生成） — │ 技能：iLsacuL 循环—— 只要该职业在场就每秒转一圈：第秒所有 iLsacuL 原地复制一只血个体；第秒它们在原地以半径自爆（苦力怕名为李朱俊泽）；第秒无事；第秒若场上 iLsacuL ≥只，则每刻以半径自爆直到一只不剩
- L17 `tellraw`（生成） — │ 技能冷却：自动（不占冷却）
- L18 `tellraw`（生成） — │ 命数：
- L19 `tellraw`（生成） — 
- L20 `tellraw`（生成） — [ 确认选择 ]以李朱俊泽参战[ 返回 ]回到主大厅菜单

## `kit/info/mars.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：火星
- L3 `tellraw`（生成） — │ 分类：星象
- L4 `tellraw`（生成） — │ 简介：掌控诅咒与混乱的邪恶行星化身
- L5 `tellraw`（生成） — │ 武器单次伤害：（诅咒剑）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（保护III
- L9 `tellraw`（生成） — │ 胸甲：金胸甲（保护I
- L10 `tellraw`（生成） — │ 护腿：金护腿（保护I
- L11 `tellraw`（生成） — │ 靴子：皮革靴子（保护III
- L12 `tellraw`（生成） — │ 物品：诅咒剑熟鸡肉 x地鸣（一次性）
- L13 `tellraw`（生成） — │ 被动：诅咒累积—— 用诅咒剑对同一目标累计次命中，目标立刻吃下缓慢III/ 虚弱 / 凋零I/ 失明 / 瞬间伤害 / 漂浮秒
- L14 `tellraw`（生成） — │ 技能：地鸣—— 一次性：聊天栏「领域展开·地鸣」，在施法者脚下 +8 召唤血巨人（乘客为血会追人的驾驶员）；巨人存活时每秒（24 刻）在周围刷出一只生灵，巨人死亡时驾驶员一起死、音乐停止
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以火星参战[ 返回 ]回到主大厅菜单

## `kit/info/mercury.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：水星
- L3 `tellraw`（生成） — │ 分类：星象
- L4 `tellraw`（生成） — │ 简介：以极速与水流行动的青色行星化身
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：青色皮革头盔
- L9 `tellraw`（生成） — │ 胸甲：青色皮革胸甲
- L10 `tellraw`（生成） — │ 护腿：青色皮革护腿
- L11 `tellraw`（生成） — │ 靴子：青色皮革靴子（保护III，深海探索者X
- L12 `tellraw`（生成） — │ 物品：水桶熟鳕鱼 x
- L13 `tellraw`（生成） — │ 被动：移动速度 +；最大生命（比常规少
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以水星参战[ 返回 ]回到主大厅菜单

## `kit/info/pirate.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：海盗
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：依托斧头与手炮的强夺者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：钻石斧
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（深蓝）
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（深蓝）
- L10 `tellraw`（生成） — │ 护腿：铁护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子
- L12 `item-name/tellraw`（生成） — │ 物品：手炮炮弹 x熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：换弹—— 丢出手炮并捡回，炮弹重置为发
- L15 `tellraw`（生成） — │ 技能冷却：秒
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以海盗参战[ 返回 ]回到主大厅菜单

## `kit/info/pluto.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：冥王星
- L3 `tellraw`（生成） — │ 分类：星象
- L4 `tellraw`（生成） — │ 简介：体积微小的遗弃行星化身
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：
- L9 `tellraw`（生成） — │ 胸甲：
- L10 `tellraw`（生成） — │ 护腿：皮革护腿
- L11 `tellraw`（生成） — │ 靴子：
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：永久隐身 + 抗性提升 V；开局出现鹦鹉分身「冥王星」，它一死本体立刻跟着死
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以冥王星参战[ 返回 ]回到主大厅菜单

## `kit/info/slime.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：史莱姆
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：灵活跳跃的杂耍者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔
- L9 `tellraw`（生成） — │ 胸甲：绿色皮革胸甲
- L10 `tellraw`（生成） — │ 护腿：铁护腿
- L11 `tellraw`（生成） — │ 靴子：钻石靴子（摔落保护III
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：永久 跳跃提升 III + 速度 I
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以史莱姆参战[ 返回 ]回到主大厅菜单

## `kit/info/sun.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：太阳
- L3 `tellraw`（生成） — │ 分类：星象
- L4 `tellraw`（生成） — │ 简介：免疫一切状态效果的恒星化身
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：金剑
单次伤害：攻击速度：附魔：火焰附加I
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：金头盔（护甲
- L9 `tellraw`（生成） — │ 胸甲：金胸甲
- L10 `tellraw`（生成） — │ 护腿：金护腿
- L11 `tellraw`（生成） — │ 靴子：金靴子
- L12 `tellraw`（生成） — │ 物品：弓（火矢I箭 x熟鸡肉 x太阳耀斑太阳黑子
- L13 `tellraw`（生成） — │ 被动：免疫一切状态效果（增益也一起免疫）
- L14 `tellraw`（生成） — │ 技能：日冕物质抛射—— 丢出弓再捡回，箭数重置为支；弓被别人捡走则秒后归还
- L15 `tellraw`（生成） — │ 技能冷却：秒（拾取即重置）
- L16 `tellraw`（生成） — │ 技能：太阳耀斑—— 右键「太阳耀斑」：格内其他玩家秒通信干扰（满屏乱码）
- L17 `tellraw`（生成） — │ 技能冷却：秒
- L18 `tellraw`（生成） — │ 技能：太阳黑子—— 右键「太阳黑子」：格内的其他玩家（不含自己）失明秒
- L19 `tellraw`（生成） — │ 技能冷却：秒
- L20 `tellraw`（生成） — │ 命数：
- L21 `tellraw`（生成） — 
- L22 `tellraw`（生成） — [ 确认选择 ]以太阳参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_archer.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·弓箭手
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：建立炮台摧毁敌人的射手工程师
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：小锤单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（暗红，保护II
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（暗红，保护II
- L10 `tellraw`（生成） — │ 护腿：皮革护腿（暗红，保护I
- L11 `tellraw`（生成） — │ 靴子：皮革靴子（暗红，保护I
- L12 `tellraw`（生成） — │ 物品：弓（换弹支）箭 x熟牛排 x炮台熔火核心
- L13 `tellraw`（生成） — │ 被动：石斧击打自家炮台可回血（每次颗心，秒冷却）
- L14 `tellraw`（生成） — │ 技能：放置炮台—— 右键「炮台」：落点部署骷髅炮台（血、免击退、力量I弓）；同时最多座，第座顶掉最旧的
- L15 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L16 `tellraw`（生成） — │ 技能：熔火核心—— 右键「熔火核心」：格内自家炮台秒熔火形态（岩浆头、金甲、抗性IV、力量II火矢II弓）
- L17 `tellraw`（生成） — │ 技能冷却：秒（上限
- L18 `tellraw`（生成） — │ 命数：
- L19 `tellraw`（生成） — 
- L20 `tellraw`（生成） — [ 确认选择 ]以里·弓箭手参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_arsonist.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·纵火狂
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：将敌人无情点燃的消耗狂徒
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：木剑
单次伤害：攻击速度：附魔：击退II、火焰附加IV
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（红色，火焰保护III
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（红色，火焰保护III
- L10 `tellraw`（生成） — │ 护腿：皮革护腿（红色，火焰保护III
- L11 `tellraw`（生成） — │ 靴子：皮革靴子（红色，火焰保护III
- L12 `tellraw`（生成） — │ 物品：打火石熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以里·纵火狂参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_bomber.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·炸弹兵
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：狂轰滥炸敌人的疯狂者
- L5 `tellraw`（生成） — │ 武器单次伤害：空手：单次伤害，攻击速度（悬停查看详情）武器：空手
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：无
- L9 `tellraw`（生成） — │ 胸甲：鲜红皮革胸甲（爆炸保护X
- L10 `tellraw`（生成） — │ 护腿：纯黑皮革护腿（爆炸保护X
- L11 `tellraw`（生成） — │ 靴子：无
- L12 `tellraw`（生成） — │ 物品：大炸弹 x跟踪炸弹 x核弹 x熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：大炸弹—— 在落点召唤秒后爆炸的苦力怕（半径
- L15 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L16 `tellraw`（生成） — │ 技能：跟踪炸弹—— 在落点召唤隐形小僵尸骑着的苦力怕，秒后爆（半径
- L17 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L18 `tellraw`（生成） — │ 技能：核弹—— 在落点召唤秒后爆炸的核弹（半径血），全体聊天栏黄字提示
- L19 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L20 `tellraw`（生成） — │ 命数：
- L21 `tellraw`（生成） — 
- L22 `tellraw`（生成） — [ 确认选择 ]以里·炸弹兵参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_enchanter.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·附魔师
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — ┃ 简介：抽卡师：一次抽卡要么涨附魔、要么白嫖护盾、要么开赌场
- L5 `tellraw`（生成） — │ 武器单次伤害：（开局，之后靠锋利成长）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：金头盔
- L9 `tellraw`（生成） — │ 胸甲：金胸甲
- L10 `tellraw`（生成） — │ 护腿：金护腿
- L11 `tellraw`（生成） — │ 靴子：金靴子
- L12 `tellraw`（生成） — ┃ 物品：金胡萝卜、「单抽」、「十连」
- L13 `tellraw`（生成） — ┃ 技能：单抽：右键受 3 点伤害抽一次（与十连共享 1 秒冷却）；十连：每 0.8 秒抽一次、共 10 次，每次 -2.5 血（与单抽共享 10 秒冷却）
- L14 `tellraw`（生成） — ┃ 概率：三星 89.4% 蓄力四星 10%大奖 0.6%
- L15 `tellraw`（生成） — ┃ 保底：前 73 抽 0.6%；第 74 抽起每抽 +6%，第 90 抽必出
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以里·附魔师参战[ 返回 ]回到主大厅菜单
- L19 `tellraw`（生成） — ┃ 四星：随机魂石 / 召唤阴兵 / 护林员 / 宇航员 / 伤害吸收 20 点（20 秒）
- L20 `tellraw`（生成） — ┃ 大奖：坐杀博徒 60 秒（生命恢复 IV，抽卡照常手动）

## `kit/info/tainted_enderman.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·末影人
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：在墙与墙之间开洞的传送者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：铁剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔
- L9 `tellraw`（生成） — │ 胸甲：紫黑皮革胸甲
- L10 `tellraw`（生成） — │ 护腿：紫黑皮革护腿
- L11 `tellraw`（生成） — │ 靴子：纯黑皮革靴（摔落保护V
- L12 `tellraw`（生成） — │ 物品：传送枪、铁剑、熟牛排 x、紫颂果 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：传送枪—— 右键开橙门，潜行右键开蓝门（格射线、只能开在实心墙面）；全场只允许一对，门活秒、每扇门秒装填。所有人都能穿（玩家 / 召唤物 / 箭 / 掉落物均可），出门后秒内不会再被传送
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以里·末影人[ 返回 ]回到主大厅菜单

## `kit/info/tainted_farmer.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·农夫
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：让耕作化作暴动的起义者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：铁铲
单次伤害：攻击速度：附魔：锋利I
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（耐久III
- L9 `tellraw`（生成） — │ 胸甲：铁胸甲（耐久III
- L10 `tellraw`（生成） — │ 护腿：皮革护腿（耐久III
- L11 `tellraw`（生成） — │ 靴子：铁靴子（耐久III
- L12 `tellraw`（生成） — │ 物品：工作台 x烤马铃薯 x开始一场起义召集农民
- L13 `tellraw`（生成） — │ 被动：与表农夫同款耕地被动：速度 II + 急迫 I秒并得麦种；播种得个小麦；吃面包再生 II + 抗性 II 各秒
- L14 `tellraw`（生成） — │ 技能：开始一场起义—— 召出血的农民起义领袖（常驻力量II+ 速度I），每秒召一只石锄农民，另有每秒由随机一只石锄农民召一只木锄农民；上限
- L15 `tellraw`（生成） — │ 技能冷却：开局个蛋，用掉不补
- L16 `tellraw`（生成） — │ 技能：召集农民—— 随机把最多只「农民」（地球召唤的同名农民也算）传送到落点
- L17 `tellraw`（生成） — │ 技能冷却：上限秒冷却
- L18 `tellraw`（生成） — │ 命数：
- L19 `tellraw`（生成） — 
- L20 `tellraw`（生成） — [ 确认选择 ]以里·农夫参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_fisher.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·渔夫
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：用术式和领域掌控全场的水中猎手
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：三叉戟
单次伤害：攻击速度：附魔：激流I
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：无
- L9 `tellraw`（生成） — │ 胸甲：鞘翅（保护V，护甲
- L10 `tellraw`（生成） — │ 护腿：无
- L11 `tellraw`（生成） — │ 靴子：皮革靴子（护甲，深海探索者X
- L12 `tellraw`（生成） — │ 物品：鱼竿（击退I熟鳕鱼 x「苍」「领域展开」
- L13 `tellraw`（生成） — │ 被动：处于水中时获得 力量 I
- L14 `tellraw`（生成） — │ 技能：术式顺转·「苍」—— 右键「苍」：秒后在格内最近敌人（无人则自己）处落半径的水球（格，只替换空气）
- L15 `tellraw`（生成） — │ 技能冷却：秒
- L16 `tellraw`（生成） — │ 技能：领域展开—— 右键「领域展开」：秒后转雨秒、激流全图可用，期间力量I；结束时停雨，自己虚弱I+ 缓慢II秒
- L17 `tellraw`（生成） — │ 技能冷却：秒
- L18 `tellraw`（生成） — │ 命数：
- L19 `tellraw`（生成） — 
- L20 `tellraw`（生成） — [ 确认选择 ]以里·渔夫参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_ghost.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·幽灵
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：失明但强大的怨念化身
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：金斧
单次伤害：攻击速度：附魔：锋利VIII
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 总护甲韧性：
- L9 `tellraw`（生成） — │ 头盔：玩家头颅（保护X，绑定诅咒）
- L10 `tellraw`（生成） — │ 胸甲：钻石胸甲（保护V，绑定诅咒）
- L11 `tellraw`（生成） — │ 护腿：无
- L12 `tellraw`（生成） — │ 靴子：无
- L13 `tellraw`（生成） — │ 物品：熟牛排 x
- L14 `tellraw`（生成） — │ 被动：永久 失明 I + 隐身 I + 速度 I
- L15 `tellraw`（生成） — │ 技能：无
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以里·幽灵参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_slime.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·史莱姆
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：把跳跃蓄成一发火箭的弹跳者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：耐久III
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔（耐久III
- L9 `tellraw`（生成） — │ 胸甲：绿色皮革胸甲（耐久III
- L10 `tellraw`（生成） — │ 护腿：铁护腿（耐久III
- L11 `tellraw`（生成） — │ 靴子：钻石靴子（摔落保护III、耐久III
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：不在空中时按住 Shift 蓄力：跳跃提升每刻升一级（I→XV），满秒为 XV；起跳或松手立即归零
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以里·史莱姆参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_tamer.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·驯兽师
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：驱使亡灵与魔物作战的召唤者
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：锁链头盔（耐久III，护甲
- L9 `tellraw`（生成） — │ 胸甲：锁链胸甲（耐久III
- L10 `tellraw`（生成） — │ 护腿：锁链护腿（耐久III
- L11 `tellraw`（生成） — │ 靴子：锁链靴子（耐久III
- L12 `tellraw`（生成） — │ 物品：亡灵仆从蛋骸骨仆从蛋爆破仆从蛋卫道仆从蛋巫祝仆从蛋怨灵仆从蛋灼炎仆从蛋熟牛排 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：亡者召唤—— 右键投出三枚之一：僵尸（铁剑）/ 骷髅（弓）/ 苦力怕；用掉一枚，其余两枚同时收走
- L15 `tellraw`（生成） — │ 技能冷却：秒（补满整组）
- L16 `tellraw`（生成） — │ 技能：魔物召唤—— 右键投出四枚之一：卫道士/ 女巫/ 恼鬼/ 烈焰人；用掉一枚，其余三枚同时收走
- L17 `tellraw`（生成） — │ 技能冷却：秒（补满整组）
- L18 `tellraw`（生成） — │ 命数：
- L19 `tellraw`（生成） — 
- L20 `tellraw`（生成） — [ 确认选择 ]以里·驯兽师参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_tank.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·坦克
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：用荆棘反弹伤害的致命肉盾
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：木剑
单次伤害：攻击速度：附魔：耐久III
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：钻石头盔（荆棘V
- L9 `tellraw`（生成） — │ 胸甲：钻石胸甲（荆棘V
- L10 `tellraw`（生成） — │ 护腿：钻石护腿（荆棘V
- L11 `tellraw`（生成） — │ 靴子：钻石靴子（荆棘V
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：永久 缓慢 I + 挖掘疲劳 I；最大生命（常规的一半）
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以里·坦克参战[ 返回 ]回到主大厅菜单

## `kit/info/tainted_warrior.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：里·战士
- L3 `tellraw`（生成） — │ 分类：经典（里）
- L4 `tellraw`（生成） — │ 简介：签订恶魔契约的狂暴战士
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：金剑
单次伤害：攻击速度：附魔：锋利III
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：金头盔（耐久III
- L9 `tellraw`（生成） — │ 胸甲：铁胸甲（耐久III
- L10 `tellraw`（生成） — │ 护腿：金护腿（耐久III
- L11 `tellraw`（生成） — │ 靴子：金靴子（耐久III
- L12 `item-name/tellraw`（生成） — │ 物品：熟牛排 x狂战士药水 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以里·战士参战[ 返回 ]回到主大厅菜单

## `kit/info/tamer.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：驯兽师
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：围绕动物的角色
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：锁链头盔（护甲
- L9 `tellraw`（生成） — │ 胸甲：锁链胸甲
- L10 `tellraw`（生成） — │ 护腿：锁链护腿
- L11 `tellraw`（生成） — │ 靴子：锁链靴子
- L12 `tellraw`（生成） — │ 物品：南瓜派 x骨头 x苹果 x鞍 x狼蛋 x马蛋 x鹦鹉蛋 x海豚蛋 x狐狸蛋 x青蛙蛋 x海龟蛋 x山羊蛋 x鲑鱼蛋 x
- L13 `tellraw`（生成） — │ 被动：
- L14 `tellraw`（生成） — │ 技能：唤狼—— 每秒获得个狼蛋，右键放狼、用骨头驯服
- L15 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以驯兽师参战[ 返回 ]回到主大厅菜单

## `kit/info/tank.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：坦克
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：高护甲低速的肉盾
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：木剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：钻石头盔
- L9 `tellraw`（生成） — │ 胸甲：钻石胸甲
- L10 `tellraw`（生成） — │ 护腿：钻石护腿
- L11 `tellraw`（生成） — │ 靴子：钻石靴子
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：缓慢 I、挖掘疲劳 I
- L14 `tellraw`（生成） — │ 技能：举盾—— 右键「举盾」：获得面秒、耐久的盾
- L15 `tellraw`（生成） — │ 技能冷却：秒
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以坦克参战[ 返回 ]回到主大厅菜单

## `kit/info/venus.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：金星
- L3 `tellraw`（生成） — │ 分类：星象
- L4 `tellraw`（生成） — │ 简介：带着舔狗作战的灼热行星化身
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：铁铲
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔
- L9 `tellraw`（生成） — │ 胸甲：金胸甲
- L10 `tellraw`（生成） — │ 护腿：金护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子
- L12 `tellraw`（生成） — │ 物品：制冷模块武装模块自爆模块熟猪排 x
- L13 `tellraw`（生成） — │ 被动：开局获得一只自动驯服的舔狗（常驻 速度 I + 抗性提升 V，随死亡保留）
- L14 `tellraw`（生成） — │ 技能：制冷模块—— 右键「制冷模块」：舔狗格内敌人每秒叠一层缓慢，秒到缓慢V，离开后逐级回落
- L15 `tellraw`（生成） — │ 技能冷却：秒
- L16 `tellraw`（生成） — │ 技能：武装模块—— 右键「武装模块」：舔狗获得 速度II、力量II、跳跃提升V，持续秒
- L17 `tellraw`（生成） — │ 技能冷却：秒
- L18 `tellraw`（生成） — │ 技能：自爆模块—— 右键「自爆模块」：在舔狗脚下引爆一只苦力怕（正常爆炸、无前摇），舔狗随后死亡，秒后在你身边复活
- L19 `tellraw`（生成） — │ 技能冷却：秒（与复活计时同步）
- L20 `tellraw`（生成） — │ 命数：
- L21 `tellraw`（生成） — 
- L22 `tellraw`（生成） — [ 确认选择 ]以金星参战[ 返回 ]回到主大厅菜单

## `kit/info/warrior.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：战士
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：铁甲冲锋的正面战士
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：铁剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔
- L9 `tellraw`（生成） — │ 胸甲：铁胸甲
- L10 `tellraw`（生成） — │ 护腿：铁护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子
- L12 `tellraw`（生成） — │ 物品：熟牛排 x金苹果 x
- L13 `tellraw`（生成） — │ 被动：开局带个金苹果
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以战士参战[ 返回 ]回到主大厅菜单

## `kit/info/werewolf.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：狼人
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：永不满足的嗜血追猎者
- L5 `item-name/tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：嗜血狼牙
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：灰色皮革头盔
- L9 `tellraw`（生成） — │ 胸甲：锁链胸甲
- L10 `tellraw`（生成） — │ 护腿：灰色皮革护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子
- L12 `tellraw`（生成） — │ 物品：生羊排 x嗅闻 x
- L13 `tellraw`（生成） — │ 被动：主武器击中玩家：饱和 I刻（+饱食 +饱和），内置冷却秒；击杀玩家：饱和 I刻（+饱食 +饱和）+ 力量 I秒
- L14 `tellraw`（生成） — │ 技能：嗅闻—— 右键「嗅闻」：自身秒速度I；其他玩家发光秒
- L15 `tellraw`（生成） — │ 技能冷却：秒补（上限
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以狼人参战[ 返回 ]回到主大厅菜单

## `kit/info/zhanshishi.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：陷阱师
- L3 `tellraw`（生成） — │ 分类：职业职业
- L4 `tellraw`（生成） — │ 简介：满地埋雷，等人来踩
- L5 `tellraw`（生成） — │ 武器单次伤害：（木剑，击退 I）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：铁头盔
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（黄）
- L10 `tellraw`（生成） — │ 护腿：铁护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴
- L12 `tellraw`（生成） — │ 物品：熟羊肉 x
- L13 `tellraw`（生成） — │ 陷阱：丢在地上即布置；自己捡回是回收，别人捡走会触发
- L14 `tellraw`（生成） — │ 绊索：上限秒补 1 → 缓慢 III + 失明 5 秒
- L15 `tellraw`（生成） — │ 漂浮：每跳跃次 +1（无上限）→ 飘浮 XII 1 秒
- L16 `tellraw`（生成） — │ 蠹虫：上限秒补 1 → 25 血「陷阱虫」（力量 I / 速度 I，对布陷阱者友好）
- L17 `tellraw`（生成） — │ 猛毒：开局个，不补货 → 中毒 II + 挖掘疲劳 II + 虚弱 10 秒
- L18 `tellraw`（生成） — │ 爆炸：上限，死亡时补货 → 召唤引燃苦力怕
- L19 `tellraw`（生成） — │ 命数：
- L20 `tellraw`（生成） — 
- L21 `tellraw`（生成） — [ 确认选择 ]以陷阱师参战[ 返回 ]回到职业职业列表

## `kit/info/zhuzhiwu.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：烛之武
- L3 `tellraw`（生成） — │ 分类：历史
- L4 `tellraw`（生成） — │ 简介：以辞令退敌的说客
- L5 `tellraw`（生成） — │ 武器单次伤害：（石剑）
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：皮革头盔（护甲 2）
- L9 `tellraw`（生成） — │ 胸甲：皮革胸甲（护甲 5）
- L10 `tellraw`（生成） — │ 护腿：皮革护腿（护甲 3）
- L11 `tellraw`（生成） — │ 靴子：皮革靴（护甲 2）
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：辞锋—— 命中任意实体时概率把它随机传送到另一名玩家处
- L14 `tellraw`（生成） — │ 技能：辞令—— 右键令牌：秒内 攻击力、攻速x10、护甲、护甲韧性
- L15 `tellraw`（生成） — │ 技能冷却：上限秒补 1
- L16 `tellraw`（生成） — │ 命数：
- L17 `tellraw`（生成） — 
- L18 `tellraw`（生成） — [ 确认选择 ]以烛之武参战[ 返回 ]回到历史列表

## `kit/info/zombie.mcfunction`

- L1 `tellraw`（生成） — 
- L2 `tellraw`（生成） — │ 职业名：僵尸
- L3 `tellraw`（生成） — │ 分类：经典（表）
- L4 `tellraw`（生成） — │ 简介：多一条血条的血牛
- L5 `tellraw`（生成） — │ 武器单次伤害：（悬停查看详情）武器：石剑
单次伤害：攻击速度：附魔：—
- L6 `tellraw`（生成） — │ 武器攻击速度：
- L7 `tellraw`（生成） — │ 总护甲值：
- L8 `tellraw`（生成） — │ 头盔：僵尸的头（无护甲）
- L9 `tellraw`（生成） — │ 胸甲：墨绿色皮革胸甲
- L10 `tellraw`（生成） — │ 护腿：墨绿色皮革护腿
- L11 `tellraw`（生成） — │ 靴子：铁靴子
- L12 `tellraw`（生成） — │ 物品：熟牛排 x
- L13 `tellraw`（生成） — │ 被动：最大生命）；选择与每次复活获得秒生命恢复 V
- L14 `tellraw`（生成） — │ 技能：无
- L15 `tellraw`（生成） — │ 命数：
- L16 `tellraw`（生成） — 
- L17 `tellraw`（生成） — [ 确认选择 ]以僵尸参战[ 返回 ]回到主大厅菜单

## `kit/li_zhujunze.mcfunction`

- L10 `item-name` — 
- L20 `tellraw` — 已选择李朱俊泽

## `kit/list/astral.mcfunction`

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

## `kit/list/classic.mcfunction`

- L1 `tellraw` — ═══ 经典（表） ═══
- L2 `tellraw` — [战士]铁甲冲锋的正面战士铁甲冲锋的正面战士
- L3 `tellraw` — [弓箭手]远程消耗的射手远程消耗的射手
- L4 `tellraw` — [坦克]高护甲低速的肉盾高护甲低速的肉盾
- L5 `tellraw` — [刺客]高速突进的暗杀者高速突进的暗杀者
- L6 `tellraw` — [纵火狂]把战场烧成灰烬的纵火者把战场烧成灰烬的纵火者
- L7 `tellraw` — [幽灵]只有一次生命，靠速度与隐身周旋的潜行者只有一次生命，靠速度与隐身周旋的潜行者
- L8 `tellraw` — [渔夫]以三叉戟与水流作战的猎手以三叉戟与水流作战的猎手
- L9 `tellraw` — [海盗]依托斧头与手炮的强夺者依托斧头与手炮的强夺者
- L10 `tellraw` — [末影人]瞬移作战的远程刺客瞬移作战的远程刺客
- L11 `tellraw` — [史莱姆]灵活跳跃的杂耍者灵活跳跃的杂耍者
- L12 `tellraw` — [驯兽师]围绕动物的角色围绕动物的角色
- L13 `tellraw` — [药剂师]用多种药水强化肉体的调配家用多种药水强化肉体的调配家
- L14 `tellraw` — [农夫]收获耕种果实的劳作者收获耕种果实的劳作者
- L15 `tellraw` — [僵尸]多一条血条的血牛多一条血条的血牛
- L16 `tellraw` — [狼人]永不满足的嗜血追猎者永不满足的嗜血追猎者
- L17 `tellraw` — [炸弹兵]以巧妙爆炸致命打击的破坏者以巧妙爆炸致命打击的破坏者
- L18 `tellraw` — [附魔师]拿书成长、越打越强的附魔战士拿书成长、越打越强的附魔战士
- L19 `tellraw` — [表职业随机]只在经典（表）职业里随机一个并直接确认只在经典（表）职业里随机一个并直接确认
- L20 `tellraw` — [返回]回到分类列表

## `kit/list/classic_chaos.mcfunction`

- L1 `tellraw` — ═══ 经典（混沌） ═══
- L2 `tellraw` — [混沌战士]使一切陷入无法挽回的罪人使一切陷入无法挽回的罪人
- L3 `tellraw` — [混沌弓箭手]倾泻魔法弹药的神射手倾泻魔法弹药的神射手
- L4 `tellraw` — [返回]回到分类列表

## `kit/list/classic_tainted.mcfunction`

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
- L13 `tellraw` — [里·附魔师]开局赌场、抽卡变强的赌徒开局赌场、抽卡变强的赌徒
- L14 `tellraw` — [里职业随机]只在经典（里）职业里随机一个并直接确认只在经典（里）职业里随机一个并直接确认
- L15 `tellraw` — [返回]回到分类列表

## `kit/list/history.mcfunction`

- L1 `tellraw` — ═══ 历史 ═══
- L2 `tellraw` — [烛之武]以辞令退敌的说客以辞令退敌的说客
- L3 `tellraw` — [返回]回到分类列表

## `kit/list/meme.mcfunction`

- L1 `tellraw` — ═══ 抽象 ═══
- L2 `tellraw` — [文明小子]惩奸除恶的板砖美猴王惩奸除恶的板砖美猴王
- L3 `tellraw` — [李朱俊泽]围绕李朱俊泽的职业围绕李朱俊泽的职业
- L4 `tellraw` — [汉堡小子]制作汉堡兽摧毁一切之人制作汉堡兽摧毁一切之人
- L5 `tellraw` — [返回]回到分类列表

## `kit/list/operator.mcfunction`

- L1 `tellraw` — ═══ 职业职业 ═══
- L2 `tellraw` — [陷阱师]满地埋雷，等人来踩满地埋雷，等人来踩
- L3 `tellraw` — [返回]回到分类列表

## `kit/list.mcfunction`

- L1 `tellraw` — ═══════ 选择职业 ═══════
- L2 `tellraw` — ── 分类 ──
- L3 `tellraw` — [经典（表）]标准职业，平衡标准职业，平衡
- L4 `tellraw` — [经典（里）]经典职业的黑暗强化版经典职业的黑暗强化版
- L5 `tellraw` — [经典（混沌）]多职业杂糅，机制复杂多职业杂糅，机制复杂
- L6 `tellraw` — [星象]基于星座/天象设计基于星座/天象设计
- L7 `tellraw` — [职业职业]参考明日方舟，机制较复杂参考明日方舟，机制较复杂
- L8 `tellraw` — [抽象]梗向、搞笑向梗向、搞笑向
- L9 `tellraw` — [历史]基于历史人物/事件基于历史人物/事件
- L10 `tellraw` — [全职业随机]在全部已实装职业里随机一个并直接确认全部已实装职业里随机一个并直接确认
- L11 `tellraw` — [返回]回到大厅菜单

## `kit/mars.mcfunction`

- L15 `item-name` — 诅咒剑
- L18 `item-lore/item-name` — 地鸣地鸣一次性：召唤巨人。
- L21 `tellraw` — 已选择火星

## `kit/mercury.mcfunction`

- L17 `item-name` — 
- L26 `tellraw` — 已选择水星

## `kit/pirate.mcfunction`

- L15 `item-name` — 
- L18 `item-name` — 手炮
- L26 `tellraw` — 已选择海盗

## `kit/pluto.mcfunction`

- L23 `tellraw` — 已选择冥王星

## `kit/slime.mcfunction`

- L19 `tellraw` — 已选择史莱姆

## `kit/sun.mcfunction`

- L11 `item-name` — 
- L26 `tellraw` — 已选择太阳

## `kit/tainted_archer.mcfunction`

- L16 `item-name` — 小锤40
- L33 `tellraw` — 已选择里·弓箭手

## `kit/tainted_arsonist.mcfunction`

- L20 `tellraw` — 已选择里·纵火狂

## `kit/tainted_bomber.mcfunction`

- L27 `tellraw` — 已选择里·炸弹兵

## `kit/tainted_enchanter.mcfunction`

- L15 `item-lore/item-name` — 单抽右键：受 3 点伤害抽一次与十连共享 1 秒冷却
- L16 `item-lore/item-name` — 十连右键：受 20 点伤害连抽十次与单抽共享 10 秒冷却
- L55 `tellraw` — 已选择里·附魔师
- L56 `tellraw` — 右键「单抽」受 3 点伤害抽一次；「十连」受 20 点伤害抽十次
- L57 `tellraw` — 抽卡涨剑/甲进度，3 点升 1 级，各 11 级封顶；冷却 60 秒

## `kit/tainted_enderman.mcfunction`

- L15 `item-name` — 传送枪
- L21 `tellraw` — 已选择里·末影人

## `kit/tainted_farmer.mcfunction`

- L20 `item-name` — 开始一场起义
- L21 `item-name` — 召集农民
- L25 `tellraw` — 已选择里·农夫

## `kit/tainted_fisher.mcfunction`

- L9 `item-name` — 
- L10 `item-name` — 
- L13 `item-name` — 
- L24 `tellraw` — 已选择里·渔夫

## `kit/tainted_ghost.mcfunction`

- L19 `tellraw` — 已选择里·幽灵

## `kit/tainted_slime.mcfunction`

- L19 `tellraw` — 已选择里·史莱姆

## `kit/tainted_tamer.mcfunction`

- L10 `item-name` — 
- L23 `tellraw` — 已选择里·驯兽师

## `kit/tainted_tank.mcfunction`

- L8 `item-name` — 
- L9 `item-name` — 
- L10 `item-name` — 
- L11 `item-name` — 
- L21 `tellraw` — 已选择里·坦克

## `kit/tainted_warrior.mcfunction`

- L17 `item-name` — 狂战士药水
- L19 `tellraw` — 已选择里·战士

## `kit/tamer.mcfunction`

- L10 `item-name` — 
- L37 `tellraw` — 已选择驯兽师

## `kit/tank.mcfunction`

- L10 `item-name` — 
- L11 `item-name` — 
- L12 `item-name` — 
- L13 `item-name` — 
- L24 `tellraw` — 已选择坦克

## `kit/venus.mcfunction`

- L38 `tellraw` — 已选择金星

## `kit/warrior.mcfunction`

- L19 `tellraw` — 已选择战士

## `kit/werewolf.mcfunction`

- L17 `item-name` — 嗜血狼牙
- L24 `tellraw` — 已选择狼人

## `kit/zhanshishi.mcfunction`

- L38 `tellraw` — 已选择陷阱师

## `kit/zhuzhiwu.mcfunction`

- L11 `item-name` — 
- L12 `item-name` — 
- L13 `item-name` — 
- L14 `item-name` — 
- L27 `tellraw` — 已选择烛之武

## `kit/zombie.mcfunction`

- L20 `tellraw` — 已选择僵尸

## `load.mcfunction`

- L659 `bossbar` — 剑 · 附魔等级 0
- L665 `bossbar` — 剑 · 附魔等级 0
- L671 `bossbar` — 剑 · 附魔等级 0
- L677 `bossbar` — 剑 · 附魔等级 0
- L683 `bossbar` — 剑 · 附魔等级 0
- L689 `bossbar` — 剑 · 附魔等级 0
- L695 `bossbar` — 剑 · 附魔等级 0
- L701 `bossbar` — 剑 · 附魔等级 0
- L707 `bossbar` — 护甲 · 附魔等级 0
- L713 `bossbar` — 护甲 · 附魔等级 0
- L719 `bossbar` — 护甲 · 附魔等级 0
- L725 `bossbar` — 护甲 · 附魔等级 0
- L731 `bossbar` — 护甲 · 附魔等级 0
- L737 `bossbar` — 护甲 · 附魔等级 0
- L743 `bossbar` — 护甲 · 附魔等级 0
- L749 `bossbar` — 护甲 · 附魔等级 0

## `lobby/build_stands.mcfunction`

- L15 `item-name` — 
- L17 `item-name` — 
- L19 `item-name` — 
- L21 `item-name` — 
- L23 `item-name` — 燃烧瓶
- L25 `item-name` — 
- L27 `item-name` — 手炮
- L29 `item-name` — 
- L31 `item-name` — 
- L33 `item-name` — 
- L35 `item-name` — 
- L37 `item-name` — 
- L39 `item-name` — 
- L41 `item-name` — 
- L43 `item-name` — 嗜血狼牙
- L45 `item-name` — 狂战士药水
- L47 `item-name` — 小锤40
- L49 `item-name` — 
- L51 `item-name` — 
- L53 `item-name` — 
- L55 `item-name` — 
- L57 `item-name` — 
- L59 `item-name` — 
- L61 `item-name` — 
- L63 `item-name` — 

## `lobby/enter.mcfunction`

- L16 `title` — 右键钓竿准备

## `lobby/give_items.mcfunction`

- L4 `item-name` — 已准备
- L5 `item-name` — 准备
- L7 `item-name` — 大厅剑

## `lobby/menu.mcfunction`

- L1 `tellraw` — ═══════ 职业战争 ═══════
- L2 `tellraw` — [ 选择职业 ]查看职业介绍并选择
- L3 `tellraw` — [ 选择地图 ]选择本局对战地图
- L4 `tellraw` — [ 初始化我 ]清空背包并重置自身状态
- L6 `tellraw` — 

## `lobby/ready_check.mcfunction`

- L6 `tellraw` — 只差未准备

## `lobby/ready_off.mcfunction`

- L7 `title` — 已取消准备

## `lobby/ready_on.mcfunction`

- L7 `title` — 已准备

## `lobby/ready_toggle.mcfunction`

- L7 `title` — 请先选择职业
- L8 `tellraw` — 你还没有选择职业，无法准备。

## `lobby/reset_self.mcfunction`

- L3 `title` — 
- L4 `title` — 已重置

## `map/mansion/decor.mcfunction`

- L57 `item-name` — 
- L58 `item-name` — 
- L59 `item-name` — 
- L60 `item-name` — 

## `map/select_arena.mcfunction`

- L4 `tellraw` — [地图]已选择：竞技场

## `map/select_cobblestone.mcfunction`

- L4 `tellraw` — [地图]已选择：君士坦丁堡

## `map/select_desert.mcfunction`

- L4 `tellraw` — [地图]已选择：沙漠

## `map/select_earth.mcfunction`

- L4 `tellraw` — [地图]已选择：地球

## `map/select_mansion.mcfunction`

- L4 `tellraw` — [地图]已选择：豪宅

## `map/select_menu.mcfunction`

- L2 `tellraw` — ═══════ 选择地图 ═══════
- L3 `tellraw` — [ 沙漠 ]经典沙漠地图
- L4 `tellraw` — [ 竞技场 ]对称竞技场地图
- L5 `tellraw` — [ 雪原 ]积雪覆盖的雪原地图
- L6 `tellraw` — [ 地球 ]围绕地球的地图
- L7 `tellraw` — [ 西安 ]围绕西安的地图
- L8 `tellraw` — [ 豪宅 ]四层高的豪宅地图
- L9 `tellraw` — [ 君士坦丁堡 ]被高大围墙围绕的四方城市
- L10 `tellraw` — [ 多伦多 ]带有矿车交通的现代都市
- L11 `tellraw` — [ 海洋 ]充满水与桥的优美岛屿群
- L12 `tellraw` — [ 矿井 ]逐层深入的地底战场
- L13 `tellraw` — [ 随机 ]随机地图
- L14 `tellraw` — [ 返回 ]返回主菜单
- L15 `tellraw` — 

## `map/select_mineshaft.mcfunction`

- L4 `tellraw` — [地图]已选择：矿井

## `map/select_ocean.mcfunction`

- L4 `tellraw` — [地图]已选择：海洋

## `map/select_random.mcfunction`

- L5 `tellraw` — [地图]已选择：随机

## `map/select_snow.mcfunction`

- L4 `tellraw` — [地图]已选择：雪原

## `map/select_toronto.mcfunction`

- L4 `tellraw` — [地图]已选择：多伦多

## `map/select_xian.mcfunction`

- L4 `tellraw` — [地图]已选择：西安

## `map/toronto/cart_1.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_10.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_11.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_2.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_3.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_4.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_5.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_6.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_7.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_8.mcfunction`

- L6 `title` — 矿车 +1

## `map/toronto/cart_9.mcfunction`

- L6 `title` — 矿车 +1

## `music/winning/uninstall.mcfunction`

- L5 `tellraw`（生成） — [NBS]Data packwinninguninstalled successfully. You may now remove it from your data pack folder.

## `music/yu_ai/ev_0000.mcfunction`

- L4 `tellraw`（生成） — ♪ 窗外的天气 ♪

## `music/yu_ai/ev_0005.mcfunction`

- L4 `tellraw`（生成） — ♪ 就像是 ♪

## `music/yu_ai/ev_0008.mcfunction`

- L4 `tellraw`（生成） — ♪ 你多变的表情 ♪

## `music/yu_ai/ev_0014.mcfunction`

- L4 `tellraw`（生成） — ♪ 下雨了 ♪

## `music/yu_ai/ev_0017.mcfunction`

- L4 `tellraw`（生成） — ♪ 雨陪我哭泣 ♪

## `music/yu_ai/ev_0022.mcfunction`

- L4 `tellraw`（生成） — ♪ 看不清 我也不想看清 ♪

## `music/yu_ai/ev_0031.mcfunction`

- L4 `tellraw`（生成） — ♪ 离开你 我安静地抽离 ♪

## `music/yu_ai/ev_0040.mcfunction`

- L4 `tellraw`（生成） — ♪ 不忍揭晓的剧情 ♪

## `music/yu_ai/ev_0047.mcfunction`

- L4 `tellraw`（生成） — ♪ 我的泪流在心里 学会放弃 ♪

## `music/yu_ai/ev_0058.mcfunction`

- L4 `tellraw`（生成） — ♪ 听雨的声音 一滴滴清晰 ♪

## `music/yu_ai/ev_0068.mcfunction`

- L4 `tellraw`（生成） — ♪ 你的呼吸像雨滴渗入我的爱里 ♪

## `music/yu_ai/ev_0081.mcfunction`

- L4 `tellraw`（生成） — ♪ 真希望雨能下不停 ♪

## `music/yu_ai/ev_0089.mcfunction`

- L4 `tellraw`（生成） — ♪ 让想念继续 让爱变透明 ♪

## `music/yu_ai/ev_0101.mcfunction`

- L4 `tellraw`（生成） — ♪ 我爱上给我勇气的 ♪

## `music/yu_ai/ev_0109.mcfunction`

- L4 `tellraw`（生成） — ♪ Rainie love ♪

## `music/yu_ai/start.mcfunction`

- L3 `tellraw`（生成） — [音乐] 雨爱

## `player/eliminate.mcfunction`

- L21 `title` — 
- L22 `title` — 你死完了！
- L25 `tellraw` — [淘汰]已死完

## `skill/alchemist/elixir_deny.mcfunction`

- L3 `title` — 本命秘药已用尽（死亡后恢复）

## `skill/alchemist/elixir_fire_res.mcfunction`

- L3 `title` — 抗火药水：3 分钟

## `skill/alchemist/elixir_slow_fall.mcfunction`

- L3 `title` — 缓降药水：90 秒

## `skill/alchemist/elixir_strength.mcfunction`

- L3 `title` — 力量药水：力量 I（40 秒）

## `skill/alchemist/elixir_turtle.mcfunction`

- L3 `title` — 神龟药水：缓慢 IV + 抗性 III（40 秒）

## `skill/alchemist/fire_invis.mcfunction`

- L3 `title` — 隐匿药剂：隐身 I（20 秒）

## `skill/alchemist/fire_jump.mcfunction`

- L3 `title` — 跳跃药剂：跳跃提升 X（10 秒）

## `skill/alchemist/fire_regen.mcfunction`

- L3 `title` — 再生药剂：生命恢复 II（15 秒）

## `skill/alchemist/fire_speed.mcfunction`

- L3 `title` — 迅捷药剂：速度 III（15 秒）

## `skill/alchemist/give_elixir_fire_res.mcfunction`

- L1 `item-name` — 抗火药水

## `skill/alchemist/give_elixir_slow_fall.mcfunction`

- L1 `item-name` — 缓降药水

## `skill/alchemist/give_elixir_strength.mcfunction`

- L1 `item-name` — 力量药水

## `skill/alchemist/give_elixir_turtle.mcfunction`

- L1 `item-name` — 神龟药水

## `skill/alchemist/give_invis.mcfunction`

- L1 `item-name` — 隐匿药剂

## `skill/alchemist/give_jump.mcfunction`

- L1 `item-name` — 跳跃药剂

## `skill/alchemist/give_regen.mcfunction`

- L1 `item-name` — 再生药剂

## `skill/alchemist/give_speed.mcfunction`

- L1 `item-name` — 迅捷药剂

## `skill/alchemist/refill_full.mcfunction`

- L4 `title` — 药剂已补满

## `skill/archer/refill.mcfunction`

- L8 `title` — 换弹完成：14 支箭

## `skill/archer/return.mcfunction`

- L6 `tellraw` — 弓箭手的弓已归还

## `skill/archer/steal.mcfunction`

- L4 `title` — 这把弓不属于你，已没收
- L7 `tellraw` — 捡走了弓箭手的弓，30 秒后归还

## `skill/arsonist/fire.mcfunction`

- L3 `title` — 燃烧瓶已投出

## `skill/arsonist/give.mcfunction`

- L2 `item-name` — 燃烧瓶
- L5 `title` — 补给：+1 燃烧瓶

## `skill/assassin/cast.mcfunction`

- L5 `title` — 隐匿冷却中

## `skill/assassin/fire.mcfunction`

- L8 `title` — 隐匿：5 秒隐身 + 速度 III

## `skill/assassin/give_item.mcfunction`

- L4 `item-name` — 隐匿

## `skill/assassin/handout.mcfunction`

- L6 `title` — 隐匿已就绪

## `skill/assassin/unhide.mcfunction`

- L4 `title` — 隐匿结束

## `skill/bomber/give_big.mcfunction`

- L1 `item-name` — 大炸弹

## `skill/bomber/give_fake.mcfunction`

- L1 `item-name` — 假核弹

## `skill/bomber/give_nuke.mcfunction`

- L1 `item-name` — 核弹

## `skill/bomber/give_small.mcfunction`

- L2 `item-name` — 小炸弹

## `skill/bomber/give_track.mcfunction`

- L1 `item-name` — 跟踪炸弹

## `skill/bomber/refill_big.mcfunction`

- L6 `title` — 补给：大炸弹 +1

## `skill/bomber/refill_fake.mcfunction`

- L6 `title` — 补给：假核弹 +1

## `skill/bomber/refill_small.mcfunction`

- L6 `title` — 补给：小炸弹 +1

## `skill/bomber/refill_track.mcfunction`

- L6 `title` — 补给：跟踪炸弹 +1

## `skill/book15/name_refresh.mcfunction`

- L2 `bossbar`（生成） — 附魔等级
- L3 `bossbar`（生成） — 附魔等级
- L4 `bossbar`（生成） — 附魔等级
- L5 `bossbar`（生成） — 附魔等级
- L6 `bossbar`（生成） — 附魔等级
- L7 `bossbar`（生成） — 附魔等级
- L8 `bossbar`（生成） — 附魔等级
- L9 `bossbar`（生成） — 附魔等级

## `skill/book15/poem_1.mcfunction`

- L2 `tellraw` — “日高犹掩水窗眠，枕簟清凉八月天。泊处或依沽酒店......宿时多伴钓鱼船。”

## `skill/book15/poem_10.mcfunction`

- L2 `tellraw` — “......我们的情人 / 不过是随便借个名字 / 用幻想吹出的肥皂泡！”

## `skill/book15/poem_11.mcfunction`

- L2 `tellraw` — “我没有名字 / 我不过才两天大......”

## `skill/book15/poem_12.mcfunction`

- L2 `tellraw` — “从一颗沙粒中见世界 / 于一朵鲜花上见天堂 / 你的掌心握住无限 / 永恒不过刹那之间...。”

## `skill/book15/poem_13.mcfunction`

- L2 `tellraw` — “在苦涩悲伤中 / 我诅咒我的星辰 / 是它使我的爱恋如此崇高......而我却如此低贱。”

## `skill/book15/poem_14.mcfunction`

- L2 `tellraw` — 黄色的树林里分出两条路 / 可惜我不能同时去涉足......

## `skill/book15/poem_15.mcfunction`

- L2 `tellraw` — “生年何时始？怀愁即俟死！念此自感伤......泣下不能已。”

## `skill/book15/poem_16.mcfunction`

- L2 `tellraw` — “我们无法理解 / 我们无法交流 / 我们是两道波频完全相异的电波......”

## `skill/book15/poem_2.mcfunction`

- L2 `tellraw` — “退身江海应无用，忧国朝廷自有贤......且向钱唐湖上去，冷吟闲醉二三年。”

## `skill/book15/poem_3.mcfunction`

- L2 `tellraw` — “......语倾三峡水，目视十行书。”

## `skill/book15/poem_4.mcfunction`

- L2 `tellraw` — “昨夜月明天似水，今晨月落水如天......天长水远人何处，芦苇萧萧一抹烟。”

## `skill/book15/poem_5.mcfunction`

- L2 `tellraw` — “万古到头归一死，醉乡葬地有高原......”

## `skill/book15/poem_6.mcfunction`

- L2 `tellraw` — “莫对月明思往事，也知消减年年。无端鹤唳一声传......西风吹只影，刚是早秋天。”

## `skill/book15/poem_7.mcfunction`

- L2 `tellraw` — “岐王宅里寻常见，崔九堂前几度闻......正是江南好风景，落花时节又逢君。”

## `skill/book15/poem_8.mcfunction`

- L2 `tellraw` — “寻浊酒，试吟篇。避人鸥鹭更翩翩......五更犹作钱塘梦，睡觉方知过眼前。‌‌”

## `skill/book15/poem_9.mcfunction`

- L2 `tellraw` — “天空是我翅膀下的湖 / 我航行着 / 在银河霞光里挣出一条澄澈的路 / 增添动力的是寒素的片帆 / 照临虚空的是仅煴熜的蜡烛......”

## `skill/book15/roll_sword.mcfunction`

- L3 `title` — 剑附魔已排队：把金剑拿在手上会自动附上

## `skill/burger/announce.mcfunction`

- L3 `tellraw` — [汉堡小子]有人蓄力已达秒，汉堡兽即将诞生……

## `skill/burger/summon.mcfunction`

- L2 `tellraw` — [汉堡小子]汉堡兽降临！

## `skill/chaos/cast.mcfunction`

- L5 `title` — 混沌重铸冷却中

## `skill/chaos/cast_do.mcfunction`

- L5 `title` — 混沌重铸
- L8 `item-lore/item-name` — 混沌重铸右键：清掉手上的武器，随机重铸一把（冷却 30 秒）

## `skill/chaos/give_1.mcfunction`

- L1 `item-lore/item-name` — 默认并不代表着弱小。相反，它们故意使其强大，为了盛宴的传播与喝采。

## `skill/chaos/give_10.mcfunction`

- L1 `item-lore/item-name` — 大型手炮“人人为我......后半句怎么说来着？”

## `skill/chaos/give_11.mcfunction`

- L1 `item-lore/item-name` — “让火焰烬化一切！”

## `skill/chaos/give_12.mcfunction`

- L1 `item-lore/item-name` — 小锤40“Build them up, break them down.”

## `skill/chaos/give_13.mcfunction`

- L1 `item-lore/item-name` — 嗜血狼牙离群者而不是害群之马。这是他们回归的唯一机会。

## `skill/chaos/give_14.mcfunction`

- L1 `item-lore/item-name` — 淳朴的他们大多不理解现状。但当那长度与他们不相称的兵器飞回时，他们都熟习地接在手中。

## `skill/chaos/give_15.mcfunction`

- L1 `item-lore/item-name` — “我的学生们还在看着我呢，再让我耍会帅吧”

## `skill/chaos/give_16.mcfunction`

- L1 `item-lore/item-name` — 它们一致认为它会使仪式变得无趣。沥沥流出的鲜血是它最后无力的辩驳。

## `skill/chaos/give_17.mcfunction`

- L1 `item-lore/item-name` — 他早已死过一次，所以现在只是重复动作。

## `skill/chaos/give_18.mcfunction`

- L1 `item-lore` — 无数悲叹的灵魂徘徊在其掌心。无法带来乐趣之人会被回收。

## `skill/chaos/give_19.mcfunction`

- L1 `item-lore/item-name` — 诅咒剑人们总是幻想电信号的集合可以轻易地改变世界。诅咒，破坏，恶咒。真正落到自己头上的，却是真切有形的战斧。

## `skill/chaos/give_2.mcfunction`

- L1 `item-lore/item-name` — 熟练，锐利。他们是佼佼者，身后是无名的尸体。耗材一般的他们这么想着，永远刺不穿那虚无的隔层。

## `skill/chaos/give_20.mcfunction`

- L1 `item-lore/item-name` — 大将军不想成为那个身份的他令人失望。他的扮演者们是跳梁小丑，从来不懂真正的尊严。

## `skill/chaos/give_21.mcfunction`

- L1 `item-lore/item-name` — 种瓜得瓜，种豆得豆。劳作真正化为成果那一刻，他们立即断绝了对原来世界的念想。

## `skill/chaos/give_3.mcfunction`

- L1 `item-lore` — 瞬息万变的世界不会容许片刻犹豫。拉弓搭箭的那刻，他们曾想过真正属于他们的战场会是这样的吗？

## `skill/chaos/give_4.mcfunction`

- L1 `item-lore/item-name` — 水星剑以为速度可以逃离一切的它没有注意到插入心脏的熟悉利刃。

## `skill/chaos/give_5.mcfunction`

- L1 `item-lore/item-name` — 混乱与癫狂支配着他们，意味着他们绝对无法想象真正的混沌。

## `skill/chaos/give_6.mcfunction`

- L1 `item-lore/item-name` — 这不过是一场游戏而已。如此认为的他们并未如预想中陷入劣势。

## `skill/chaos/give_7.mcfunction`

- L1 `item-lore/item-name` — 他们最先习惯了世界的变革。毕竟予取予求者不用思考来处，只须打开来路。

## `skill/chaos/give_8.mcfunction`

- L1 `item-lore/item-name` — 它每天都在升起，没有人问过它是否愿意。

## `skill/chaos/give_9.mcfunction`

- L1 `item-lore` — 权柄。别无所需。

## `skill/chaos/start.mcfunction`

- L3 `item-lore/item-name` — 默认并不代表着弱小。相反，它们故意使其强大，为了盛宴的传播与喝采。

## `skill/chaos_archer/arrow.mcfunction`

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

## `skill/civil/auto.mcfunction`

- L9 `title` — 补给：+1 口水

## `skill/civil/demon_cast.mcfunction`

- L7 `title` — 恶魔形态冷却中

## `skill/civil/demon_end.mcfunction`

- L17 `title` — 恶魔形态结束

## `skill/civil/demon_start.mcfunction`

- L20 `title` — 恶魔形态
- L21 `title` — 60 秒

## `skill/civil/give_demon_spit.mcfunction`

- L1 `item-name` — 恶魔口水

## `skill/civil/give_demon_token.mcfunction`

- L1 `item-name` — 恶魔形态

## `skill/civil/give_spit.mcfunction`

- L1 `item-name` — 口水

## `skill/earth/auto.mcfunction`

- L7 `title` — 补给：召唤生灵 +1

## `skill/earth/explainer_leave.mcfunction`

- L7 `tellraw` — 讲解石

## `skill/earth/give_egg.mcfunction`

- L2 `item-name` — 召唤生灵

## `skill/earth/hydrator_death.mcfunction`

- L5 `tellraw` — 补水啦

## `skill/earth/leaker_report.mcfunction`

- L2 `tellraw` — 本次事故责任人是

## `skill/earth/summon.mcfunction`

- L9 `title` — 生灵已降临

## `skill/enchanter/apply_chest_blast_protection.mcfunction`

- L24 `tellraw` — [附魔]胸甲 · 爆炸保护级

## `skill/enchanter/apply_chest_fire_protection.mcfunction`

- L24 `tellraw` — [附魔]胸甲 · 火焰保护级

## `skill/enchanter/apply_chest_projectile_protection.mcfunction`

- L24 `tellraw` — [附魔]胸甲 · 弹射物保护级

## `skill/enchanter/apply_chest_protection.mcfunction`

- L24 `tellraw` — [附魔]胸甲 · 保护级

## `skill/enchanter/apply_chest_thorns.mcfunction`

- L24 `tellraw` — [附魔]胸甲 · 荆棘级

## `skill/enchanter/apply_feet_blast_protection.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 爆炸保护级

## `skill/enchanter/apply_feet_depth_strider.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 深海探索者级

## `skill/enchanter/apply_feet_feather_falling.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 摔落缓冲级

## `skill/enchanter/apply_feet_fire_protection.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 火焰保护级

## `skill/enchanter/apply_feet_frost_walker.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 冰霜行者级

## `skill/enchanter/apply_feet_projectile_protection.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 弹射物保护级

## `skill/enchanter/apply_feet_protection.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 保护级

## `skill/enchanter/apply_feet_soul_speed.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 灵魂疾行级

## `skill/enchanter/apply_feet_thorns.mcfunction`

- L24 `tellraw` — [附魔]靴子 · 荆棘级

## `skill/enchanter/apply_head_aqua_affinity.mcfunction`

- L12 `tellraw` — [附魔]头盔 · 荆棘级

## `skill/enchanter/apply_head_blast_protection.mcfunction`

- L24 `tellraw` — [附魔]头盔 · 爆炸保护级

## `skill/enchanter/apply_head_fire_protection.mcfunction`

- L24 `tellraw` — [附魔]头盔 · 火焰保护级

## `skill/enchanter/apply_head_projectile_protection.mcfunction`

- L24 `tellraw` — [附魔]头盔 · 弹射物保护级

## `skill/enchanter/apply_head_protection.mcfunction`

- L24 `tellraw` — [附魔]头盔 · 保护级

## `skill/enchanter/apply_head_respiration.mcfunction`

- L24 `tellraw` — [附魔]头盔 · 水下呼吸级

## `skill/enchanter/apply_head_thorns.mcfunction`

- L24 `tellraw` — [附魔]头盔 · 荆棘级

## `skill/enchanter/apply_legs_blast_protection.mcfunction`

- L24 `tellraw` — [附魔]护腿 · 爆炸保护级

## `skill/enchanter/apply_legs_fire_protection.mcfunction`

- L24 `tellraw` — [附魔]护腿 · 火焰保护级

## `skill/enchanter/apply_legs_projectile_protection.mcfunction`

- L24 `tellraw` — [附魔]护腿 · 弹射物保护级

## `skill/enchanter/apply_legs_protection.mcfunction`

- L24 `tellraw` — [附魔]护腿 · 保护级

## `skill/enchanter/apply_legs_swift_sneak.mcfunction`

- L14 `tellraw` — [附魔]护腿 · 荆棘级

## `skill/enchanter/apply_legs_thorns.mcfunction`

- L24 `tellraw` — [附魔]护腿 · 荆棘级

## `skill/enchanter/apply_sword_fire_aspect.mcfunction`

- L24 `tellraw` — [附魔]剑 · 火焰附加级

## `skill/enchanter/apply_sword_knockback.mcfunction`

- L24 `tellraw` — [附魔]剑 · 击退级

## `skill/enchanter/apply_sword_sharpness.mcfunction`

- L24 `tellraw` — [附魔]剑 · 锋利级

## `skill/enchanter/apply_sword_smite.mcfunction`

- L24 `tellraw` — [附魔]剑 · 亡灵杀手级

## `skill/enchanter/apply_sword_speed.mcfunction`

- L9 `item-name` — 
- L10 `item-name` — 
- L11 `item-name` — 
- L12 `item-name` — 
- L13 `item-name` — 
- L14 `item-name` — 
- L15 `item-name` — 
- L16 `item-name` — 
- L17 `item-name` — 
- L18 `item-name` — 
- L19 `item-name` — 
- L20 `item-name` — 
- L21 `item-name` — 
- L22 `item-name` — 
- L25 `tellraw` — [附魔]剑 · 攻速层
- L26 `tellraw` — [附魔]剑 · 攻速已满（12 层）

## `skill/enchanter/apply_sword_sweeping.mcfunction`

- L24 `tellraw` — [附魔]剑 · 横扫之刃级

## `skill/enchanter/name_refresh.mcfunction`

- L2 `bossbar`（生成） — 剑 · 附魔等级 0
- L3 `bossbar`（生成） — 护甲 · 附魔等级 0
- L4 `bossbar`（生成） — 剑 · 附魔等级 1
- L5 `bossbar`（生成） — 护甲 · 附魔等级 1
- L6 `bossbar`（生成） — 剑 · 附魔等级 2
- L7 `bossbar`（生成） — 护甲 · 附魔等级 2
- L8 `bossbar`（生成） — 剑 · 附魔等级 3
- L9 `bossbar`（生成） — 护甲 · 附魔等级 3
- L10 `bossbar`（生成） — 剑 · 附魔等级 4
- L11 `bossbar`（生成） — 护甲 · 附魔等级 4
- L12 `bossbar`（生成） — 剑 · 附魔等级 5
- L13 `bossbar`（生成） — 护甲 · 附魔等级 5
- L14 `bossbar`（生成） — 剑 · 附魔等级 6
- L15 `bossbar`（生成） — 护甲 · 附魔等级 6
- L16 `bossbar`（生成） — 剑 · 附魔等级 7
- L17 `bossbar`（生成） — 护甲 · 附魔等级 7
- L18 `bossbar`（生成） — 剑 · 附魔等级 8
- L19 `bossbar`（生成） — 护甲 · 附魔等级 8
- L20 `bossbar`（生成） — 剑 · 附魔等级 9
- L21 `bossbar`（生成） — 护甲 · 附魔等级 9
- L22 `bossbar`（生成） — 剑 · 附魔等级 10
- L23 `bossbar`（生成） — 护甲 · 附魔等级 10
- L24 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L25 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L26 `bossbar`（生成） — 剑 · 附魔等级 0
- L27 `bossbar`（生成） — 护甲 · 附魔等级 0
- L28 `bossbar`（生成） — 剑 · 附魔等级 1
- L29 `bossbar`（生成） — 护甲 · 附魔等级 1
- L30 `bossbar`（生成） — 剑 · 附魔等级 2
- L31 `bossbar`（生成） — 护甲 · 附魔等级 2
- L32 `bossbar`（生成） — 剑 · 附魔等级 3
- L33 `bossbar`（生成） — 护甲 · 附魔等级 3
- L34 `bossbar`（生成） — 剑 · 附魔等级 4
- L35 `bossbar`（生成） — 护甲 · 附魔等级 4
- L36 `bossbar`（生成） — 剑 · 附魔等级 5
- L37 `bossbar`（生成） — 护甲 · 附魔等级 5
- L38 `bossbar`（生成） — 剑 · 附魔等级 6
- L39 `bossbar`（生成） — 护甲 · 附魔等级 6
- L40 `bossbar`（生成） — 剑 · 附魔等级 7
- L41 `bossbar`（生成） — 护甲 · 附魔等级 7
- L42 `bossbar`（生成） — 剑 · 附魔等级 8
- L43 `bossbar`（生成） — 护甲 · 附魔等级 8
- L44 `bossbar`（生成） — 剑 · 附魔等级 9
- L45 `bossbar`（生成） — 护甲 · 附魔等级 9
- L46 `bossbar`（生成） — 剑 · 附魔等级 10
- L47 `bossbar`（生成） — 护甲 · 附魔等级 10
- L48 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L49 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L50 `bossbar`（生成） — 剑 · 附魔等级 0
- L51 `bossbar`（生成） — 护甲 · 附魔等级 0
- L52 `bossbar`（生成） — 剑 · 附魔等级 1
- L53 `bossbar`（生成） — 护甲 · 附魔等级 1
- L54 `bossbar`（生成） — 剑 · 附魔等级 2
- L55 `bossbar`（生成） — 护甲 · 附魔等级 2
- L56 `bossbar`（生成） — 剑 · 附魔等级 3
- L57 `bossbar`（生成） — 护甲 · 附魔等级 3
- L58 `bossbar`（生成） — 剑 · 附魔等级 4
- L59 `bossbar`（生成） — 护甲 · 附魔等级 4
- L60 `bossbar`（生成） — 剑 · 附魔等级 5
- L61 `bossbar`（生成） — 护甲 · 附魔等级 5
- L62 `bossbar`（生成） — 剑 · 附魔等级 6
- L63 `bossbar`（生成） — 护甲 · 附魔等级 6
- L64 `bossbar`（生成） — 剑 · 附魔等级 7
- L65 `bossbar`（生成） — 护甲 · 附魔等级 7
- L66 `bossbar`（生成） — 剑 · 附魔等级 8
- L67 `bossbar`（生成） — 护甲 · 附魔等级 8
- L68 `bossbar`（生成） — 剑 · 附魔等级 9
- L69 `bossbar`（生成） — 护甲 · 附魔等级 9
- L70 `bossbar`（生成） — 剑 · 附魔等级 10
- L71 `bossbar`（生成） — 护甲 · 附魔等级 10
- L72 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L73 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L74 `bossbar`（生成） — 剑 · 附魔等级 0
- L75 `bossbar`（生成） — 护甲 · 附魔等级 0
- L76 `bossbar`（生成） — 剑 · 附魔等级 1
- L77 `bossbar`（生成） — 护甲 · 附魔等级 1
- L78 `bossbar`（生成） — 剑 · 附魔等级 2
- L79 `bossbar`（生成） — 护甲 · 附魔等级 2
- L80 `bossbar`（生成） — 剑 · 附魔等级 3
- L81 `bossbar`（生成） — 护甲 · 附魔等级 3
- L82 `bossbar`（生成） — 剑 · 附魔等级 4
- L83 `bossbar`（生成） — 护甲 · 附魔等级 4
- L84 `bossbar`（生成） — 剑 · 附魔等级 5
- L85 `bossbar`（生成） — 护甲 · 附魔等级 5
- L86 `bossbar`（生成） — 剑 · 附魔等级 6
- L87 `bossbar`（生成） — 护甲 · 附魔等级 6
- L88 `bossbar`（生成） — 剑 · 附魔等级 7
- L89 `bossbar`（生成） — 护甲 · 附魔等级 7
- L90 `bossbar`（生成） — 剑 · 附魔等级 8
- L91 `bossbar`（生成） — 护甲 · 附魔等级 8
- L92 `bossbar`（生成） — 剑 · 附魔等级 9
- L93 `bossbar`（生成） — 护甲 · 附魔等级 9
- L94 `bossbar`（生成） — 剑 · 附魔等级 10
- L95 `bossbar`（生成） — 护甲 · 附魔等级 10
- L96 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L97 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L98 `bossbar`（生成） — 剑 · 附魔等级 0
- L99 `bossbar`（生成） — 护甲 · 附魔等级 0
- L100 `bossbar`（生成） — 剑 · 附魔等级 1
- L101 `bossbar`（生成） — 护甲 · 附魔等级 1
- L102 `bossbar`（生成） — 剑 · 附魔等级 2
- L103 `bossbar`（生成） — 护甲 · 附魔等级 2
- L104 `bossbar`（生成） — 剑 · 附魔等级 3
- L105 `bossbar`（生成） — 护甲 · 附魔等级 3
- L106 `bossbar`（生成） — 剑 · 附魔等级 4
- L107 `bossbar`（生成） — 护甲 · 附魔等级 4
- L108 `bossbar`（生成） — 剑 · 附魔等级 5
- L109 `bossbar`（生成） — 护甲 · 附魔等级 5
- L110 `bossbar`（生成） — 剑 · 附魔等级 6
- L111 `bossbar`（生成） — 护甲 · 附魔等级 6
- L112 `bossbar`（生成） — 剑 · 附魔等级 7
- L113 `bossbar`（生成） — 护甲 · 附魔等级 7
- L114 `bossbar`（生成） — 剑 · 附魔等级 8
- L115 `bossbar`（生成） — 护甲 · 附魔等级 8
- L116 `bossbar`（生成） — 剑 · 附魔等级 9
- L117 `bossbar`（生成） — 护甲 · 附魔等级 9
- L118 `bossbar`（生成） — 剑 · 附魔等级 10
- L119 `bossbar`（生成） — 护甲 · 附魔等级 10
- L120 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L121 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L122 `bossbar`（生成） — 剑 · 附魔等级 0
- L123 `bossbar`（生成） — 护甲 · 附魔等级 0
- L124 `bossbar`（生成） — 剑 · 附魔等级 1
- L125 `bossbar`（生成） — 护甲 · 附魔等级 1
- L126 `bossbar`（生成） — 剑 · 附魔等级 2
- L127 `bossbar`（生成） — 护甲 · 附魔等级 2
- L128 `bossbar`（生成） — 剑 · 附魔等级 3
- L129 `bossbar`（生成） — 护甲 · 附魔等级 3
- L130 `bossbar`（生成） — 剑 · 附魔等级 4
- L131 `bossbar`（生成） — 护甲 · 附魔等级 4
- L132 `bossbar`（生成） — 剑 · 附魔等级 5
- L133 `bossbar`（生成） — 护甲 · 附魔等级 5
- L134 `bossbar`（生成） — 剑 · 附魔等级 6
- L135 `bossbar`（生成） — 护甲 · 附魔等级 6
- L136 `bossbar`（生成） — 剑 · 附魔等级 7
- L137 `bossbar`（生成） — 护甲 · 附魔等级 7
- L138 `bossbar`（生成） — 剑 · 附魔等级 8
- L139 `bossbar`（生成） — 护甲 · 附魔等级 8
- L140 `bossbar`（生成） — 剑 · 附魔等级 9
- L141 `bossbar`（生成） — 护甲 · 附魔等级 9
- L142 `bossbar`（生成） — 剑 · 附魔等级 10
- L143 `bossbar`（生成） — 护甲 · 附魔等级 10
- L144 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L145 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L146 `bossbar`（生成） — 剑 · 附魔等级 0
- L147 `bossbar`（生成） — 护甲 · 附魔等级 0
- L148 `bossbar`（生成） — 剑 · 附魔等级 1
- L149 `bossbar`（生成） — 护甲 · 附魔等级 1
- L150 `bossbar`（生成） — 剑 · 附魔等级 2
- L151 `bossbar`（生成） — 护甲 · 附魔等级 2
- L152 `bossbar`（生成） — 剑 · 附魔等级 3
- L153 `bossbar`（生成） — 护甲 · 附魔等级 3
- L154 `bossbar`（生成） — 剑 · 附魔等级 4
- L155 `bossbar`（生成） — 护甲 · 附魔等级 4
- L156 `bossbar`（生成） — 剑 · 附魔等级 5
- L157 `bossbar`（生成） — 护甲 · 附魔等级 5
- L158 `bossbar`（生成） — 剑 · 附魔等级 6
- L159 `bossbar`（生成） — 护甲 · 附魔等级 6
- L160 `bossbar`（生成） — 剑 · 附魔等级 7
- L161 `bossbar`（生成） — 护甲 · 附魔等级 7
- L162 `bossbar`（生成） — 剑 · 附魔等级 8
- L163 `bossbar`（生成） — 护甲 · 附魔等级 8
- L164 `bossbar`（生成） — 剑 · 附魔等级 9
- L165 `bossbar`（生成） — 护甲 · 附魔等级 9
- L166 `bossbar`（生成） — 剑 · 附魔等级 10
- L167 `bossbar`（生成） — 护甲 · 附魔等级 10
- L168 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L169 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L170 `bossbar`（生成） — 剑 · 附魔等级 0
- L171 `bossbar`（生成） — 护甲 · 附魔等级 0
- L172 `bossbar`（生成） — 剑 · 附魔等级 1
- L173 `bossbar`（生成） — 护甲 · 附魔等级 1
- L174 `bossbar`（生成） — 剑 · 附魔等级 2
- L175 `bossbar`（生成） — 护甲 · 附魔等级 2
- L176 `bossbar`（生成） — 剑 · 附魔等级 3
- L177 `bossbar`（生成） — 护甲 · 附魔等级 3
- L178 `bossbar`（生成） — 剑 · 附魔等级 4
- L179 `bossbar`（生成） — 护甲 · 附魔等级 4
- L180 `bossbar`（生成） — 剑 · 附魔等级 5
- L181 `bossbar`（生成） — 护甲 · 附魔等级 5
- L182 `bossbar`（生成） — 剑 · 附魔等级 6
- L183 `bossbar`（生成） — 护甲 · 附魔等级 6
- L184 `bossbar`（生成） — 剑 · 附魔等级 7
- L185 `bossbar`（生成） — 护甲 · 附魔等级 7
- L186 `bossbar`（生成） — 剑 · 附魔等级 8
- L187 `bossbar`（生成） — 护甲 · 附魔等级 8
- L188 `bossbar`（生成） — 剑 · 附魔等级 9
- L189 `bossbar`（生成） — 护甲 · 附魔等级 9
- L190 `bossbar`（生成） — 剑 · 附魔等级 10
- L191 `bossbar`（生成） — 护甲 · 附魔等级 10
- L192 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L193 `bossbar`（生成） — 护甲 · 附魔等级 11（满）

## `skill/enchanter/sw_queue.mcfunction`

- L8 `title` — 剑升到级（拿剑时补附魔）

## `skill/enderman/fire.mcfunction`

- L3 `title` — 末影之珠已投出

## `skill/enderman/give.mcfunction`

- L6 `title` — 末影之珠 +1

## `skill/enderman/kit_use.mcfunction`

- L3 `title` — 传送枪装填中…

## `skill/enderman/portal_close.mcfunction`

- L3 `bossbar` — □ 橙门
- L6 `bossbar` — □ 蓝门
- L9 `bossbar` — □ 红门
- L12 `bossbar` — □ 紫门

## `skill/enderman/portal_place.mcfunction`

- L44 `bossbar` — ■ 橙门
- L47 `bossbar` — ■ 蓝门
- L50 `bossbar` — ■ 红门
- L53 `bossbar` — ■ 紫门

## `skill/enderman/portal_ray.mcfunction`

- L47 `title` — 太远了——20 格内没有可开门的墙面

## `skill/enderman/soul_use.mcfunction`

- L3 `title` — 魂石门装填中…

## `skill/fisher/cast.mcfunction`

- L5 `title` — 寻戟冷却中

## `skill/fisher/fire.mcfunction`

- L2 `title` — 你已持有三叉戟
- L4 `title` — 三叉戟尚未离场

## `skill/fisher/give_egg.mcfunction`

- L2 `item-name` — 寻戟

## `skill/fisher/handout.mcfunction`

- L6 `title` — 寻回三叉戟已就绪

## `skill/fisher/refill.mcfunction`

- L2 `item-name` — 
- L6 `title` — 寻回三叉戟（冷却 30 秒）

## `skill/halley/auto.mcfunction`

- L6 `title` — 补给：天堂制造

## `skill/halley/burn.mcfunction`

- L4 `tellraw` — 高温灼烧

## `skill/halley/cast.mcfunction`

- L5 `title` — 天堂制造

## `skill/halley/give_egg.mcfunction`

- L2 `item-name` — 天堂制造

## `skill/halley/heat_warn.mcfunction`

- L5 `tellraw` — 温度升高......

## `skill/li_zhujunze/auto.mcfunction`

- L7 `title` — 补给：iLsacuL +1

## `skill/li_zhujunze/boom5.mcfunction`

- L1 `item-name` — 李朱俊泽

## `skill/li_zhujunze/boom8.mcfunction`

- L1 `item-name` — 李朱俊泽

## `skill/li_zhujunze/cast.mcfunction`

- L7 `title` — iLsacuL 已出现

## `skill/li_zhujunze/give_egg.mcfunction`

- L2 `item-name` — iLsacuLiLsacuL

## `skill/mars/curse.mcfunction`

- L12 `title` — 诅咒降临

## `skill/mars/domain_cast.mcfunction`

- L4 `tellraw` — 领域展开
- L5 `tellraw` — 地 鸣

## `skill/mars/giant_end.mcfunction`

- L8 `tellraw` — 地鸣停止了

## `skill/mars/giant_spawn.mcfunction`

- L2 `item-name` — GIANTcontroller

## `skill/mars/wild_hit.mcfunction`

- L4 `title` — 诅咒

## `skill/pirate/fire.mcfunction`

- L6 `title` — 手炮已射击，换弹冷却 30 秒

## `skill/pirate/give_crossbow.mcfunction`

- L2 `item-name` — 手炮

## `skill/pirate/reload.mcfunction`

- L2 `title` — 换弹冷却中
- L7 `title` — 手炮已装填，无需换弹
- L11 `title` — 换弹完成：手炮炮弹 ×1

## `skill/pirate/return.mcfunction`

- L6 `tellraw` — 海盗的手炮已归还

## `skill/pirate/steal.mcfunction`

- L4 `title` — 这把弩不属于你，已没收
- L7 `tellraw` — 捡走了海盗的手炮，30 秒后归还

## `skill/soul/archer_apply.mcfunction`

- L2 `item-name` — 魂石之箭
- L3 `item-name` — 魂石之弓
- L8 `title` — 魂石·疾射：无限 I 冲击 I（20 秒）

## `skill/soul/bow_expire.mcfunction`

- L8 `title` — 魂石之弓已消失

## `skill/soul/earth_apply.mcfunction`

- L11 `title` — 魂石·万物：4 只生灵将在此集结（2 秒）

## `skill/soul/fisher_expire.mcfunction`

- L11 `title` — 魂石·激流已消失

## `skill/soul/fisher_open.mcfunction`

- L2 `tellraw` — 无量空渔

## `skill/soul/ghost_apply.mcfunction`

- L7 `title` — 魂石·幽影：隐身（20 秒），攻击玩家可召阴兵

## `skill/soul/give.mcfunction`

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

## `skill/soul/li_apply.mcfunction`

- L12 `item-name` — iLsacuL
- L14 `title` — 魂石·iLsacuL：获得一只抗性提升 V 的 iLsacuL（常驻）

## `skill/soul/mars_expire.mcfunction`

- L10 `tellraw` — 地鸣停止了
- L11 `title` — 魂石·地鸣已消失

## `skill/soul/mars_spawn.mcfunction`

- L2 `item-name` — GIANTcontroller

## `skill/soul/pirate_expire.mcfunction`

- L8 `title` — 魂石大型手炮已消失

## `skill/soul/slime_apply.mcfunction`

- L11 `title` — 魂石·蓄力：跳跃提升 III + 速度 I + 蓄力火箭跳（20 秒）

## `skill/soul/slime_expire.mcfunction`

- L9 `title` — 魂石·蓄力已消散

## `skill/soul/soul_ep_expire.mcfunction`

- L7 `bossbar` — □ 红门
- L10 `bossbar` — □ 紫门
- L13 `title` — 魂石·传送已消散

## `skill/soul/sun_apply.mcfunction`

- L12 `title` — 魂石·日蚀：10 格内其他人失明 20 秒，噪音会一直跟着他们

## `skill/soul/tamer_apply.mcfunction`

- L7 `title` — 魂石·兽群：20 秒内每 5 秒一波（4 狗 + 16 兽）

## `skill/soul/use_assassin.mcfunction`

- L11 `title` — 魂石·暗袭：速度 II + 隐身 I（20 秒）

## `skill/soul/use_ep.mcfunction`

- L3 `item-name` — 魂石·传送枪
- L9 `title` — 魂石·传送：红门 / 紫门（20 秒）

## `skill/soul/use_farm.mcfunction`

- L20 `tellraw` — 农夫魂石·起义
- L22 `title` — 魂石·起义：起义领袖已就位

## `skill/soul/use_fisher.mcfunction`

- L9 `item-name` — 
- L15 `tellraw` — 领域展开
- L24 `title` — 魂石·激流：激流 I 三叉戟（20 秒）

## `skill/soul/use_mars.mcfunction`

- L10 `tellraw` — 火星魂石·地鸣
- L30 `title` — 魂石·地鸣：巨人 20 秒

## `skill/soul/use_mercury.mcfunction`

- L6 `title` — 魂石·极速：20 秒移动速度 +200%

## `skill/soul/use_pirate.mcfunction`

- L9 `item-name` — 大型手炮
- L16 `title` — 魂石·大型手炮：1 把多重射击手炮 + 3 发炮弹（20 秒）

## `skill/soul/use_tank.mcfunction`

- L7 `title` — 魂石·磐石：缓慢 III + 抗性 III（20 秒）

## `skill/soul/use_warrior.mcfunction`

- L8 `title` — 魂石·战意：力量 I（20 秒）

## `skill/soul/venus_apply.mcfunction`

- L2 `item-name` — 舔狗
- L9 `title` — 魂石·舔狗：20 秒后自爆

## `skill/soul/zombie_apply.mcfunction`

- L9 `title` — 魂石·血怒：生命上限 +20、瞬间治疗 I、生命恢复 I（20 秒）

## `skill/soul/zombie_expire.mcfunction`

- L7 `title` — 魂石·血怒已消散

## `skill/sun/flare_cast.mcfunction`

- L6 `title` — 太阳耀斑冷却中

## `skill/sun/flare_end.mcfunction`

- L3 `title` — 
- L4 `title` — 信号恢复

## `skill/sun/flare_fire.mcfunction`

- L10 `tellraw` — 领域展开：太阳耀斑
- L13 `title` — 太阳耀斑：15 秒冷却

## `skill/sun/give_flare.mcfunction`

- L2 `item-name` — 太阳耀斑

## `skill/sun/give_spot.mcfunction`

- L2 `item-name` — 太阳黑子

## `skill/sun/noise/1.mcfunction`

- L1 `title`（生成） — 【菜乌驿站】您有十斤避孕套已送到菜乌驿站。取件码9-1-778
- L2 `title`（生成） — 【菜乌驿站】您有十斤避孕套已送到菜乌驿站。取件码9-1-778
- L3 `title`（生成） — 【菜乌驿站】您有十斤避孕套已送到菜乌驿站。取件码9-1-778
- L4 `tellraw`（生成） — 【菜乌驿站】您有十斤避孕套已送到菜乌驿站。取件码9-1-778

## `skill/sun/noise/10.mcfunction`

- L1 `title`（生成） — 像素方块的硬核😏才是王道😭你的卡通画风根本没技巧🤣萌趣的世界才受大众喜爱😘你的硬核玩法早就被时代落败🙄一纸判决写下过往的纷争轨迹🧐两百余项元素曾有着相似的踪迹🤓全球发行走过十余年的光阴😏无数玩家沉淀出独有的底蕴🫡
- L2 `title`（生成） — 软萌的画风就是我们的底气🤣卡通形象自带鲜活的灵气😎羽蛇神盘踞雨林神庙的腹地😅萌眼星的异兽自有独特的脾气😵远古黑龙翱翔地心的天地🤑这些生灵你从来无从寻觅😡
- L3 `title`（生成） — 开放模组任由创意肆意生长😃万千材质包重塑世界的模样🤭无边地图没有边界可以阻挡🥰海外服务器连接着四面八方😆独特生灵撑起故事的肌理😰团子与仓鼠带来日常的欢愉😆触发器编织天马行空的谜题😇工坊里面天天都有新作投递👽红石能驱动千变万化机关套路😈照搬的机制只会生硬套取思路🤫原生生物有着独有的行为思路👺换皮的模组全都是拼凑产物👿
- L4 `tellraw`（生成） — 像素方块的硬核😏才是王道😭你的卡通画风根本没技巧🤣萌趣的世界才受大众喜爱😘你的硬核玩法早就被时代落败🙄一纸判决写下过往的纷争轨迹🧐两百余项元素曾有着相似的踪迹🤓全球发行走过十余年的光阴😏无数玩家沉淀出独有的底蕴🫡繁琐的电路只会困住新手脚步😫一键生成建筑带来畅快的幸福😄原生玩偶有着软萌鲜活的风度😷轻量化体验才是大众的归宿😚说白了🤔侏罗纪老头😂你这游戏全是小学生在玩☠️闹吃你别得意😒我的游戏比你高级🤣是你偷走我的U盘害了我的游戏👿别在这胡言乱语有本事比比实力

## `skill/sun/noise/100.mcfunction`

- L1 `title`（生成） — 女生这话里的一句一字都像是狠狠砸下的巨锤一般，一下又一下地夯击着我那脆弱的心灵。我发愣在原地良久。被这句灵魂拷问摧残了良久。最终，我再也绷不住了，委屈的眼泪倔强地从眼角挤出：
- L2 `title`（生成） — 我，我喜欢夹克子......
- L3 `title`（生成） — 这是什么啊😩🤳这是什么啊😩🤳这是什么啊😩🤳
- L4 `tellraw`（生成） — 还搁这解说呢，十三区被圣主围困了，布莱克警长组织人手突围呢，十一生肖都到齐了，就差你这头猪了

## `skill/sun/noise/101.mcfunction`

- L1 `title`（生成） — “唔...llya再睡五分钟嘛...”monesy迷迷糊糊地睁开眼，嘟囔着：“可是被窝好暖和...妮妮抱抱才能起来～”说着伸出手，像只小猫一样往NiKo怀里钻。NiKo无奈地笑了笑，一把将她捞起来，轻轻拍了拍她的后背：“好啦好啦，抱抱就起来,不然一会亨特哥哥要来笑你喽。”
- L2 `title`（生成） — 厨房里飘着烤面包的香气，hunter正忙着煎蛋，NiKo在摆弄着咖啡机。monesy蹦蹦跳跳地跑过去，从后面抱住hunter的腰：“表哥表哥，今天煎蛋要溏心的哦～”hunter被她吓了一跳，手里的铲子差点掉下来，无奈地笑道：“llya，你这样突然抱上来，蛋都要煎糊了。”
- L3 `title`（生成） — monesy吐了吐舌头，又凑到NiKo：“咖啡要加好多好多奶，llya怕苦～”NiKo揉了揉她的头发，宠溺地说：“知道啦，小公主的咖啡当然要甜甜的。”
- L4 `tellraw`（生成） — 早餐桌上，monesy一边咬着溏心蛋，一边晃着腿：“今天去游乐园，llya要坐三次摩天轮！还要吃棉花糖！”NiKo笑着递给她一片涂好果酱的面包：“好好好，都依你。不过吃完早餐得先把外套穿上，早上风大。”

## `skill/sun/noise/102.mcfunction`

- L1 `title`（生成） — “唔...llya再睡五分钟嘛...”monesy迷迷糊糊地睁开眼，嘟囔着：“可是被窝好暖和...妮妮抱抱才能起来～”说着伸出手，像只小猫一样往NiKo怀里钻。NiKo无奈地笑了笑，一把将她捞起来，轻轻拍了拍她的后背：“好啦好啦，抱抱就起来,不然一会亨特哥哥要来笑你喽。”
- L2 `title`（生成） — 厨房里飘着烤面包的香气，hunter正忙着煎蛋，NiKo在摆弄着咖啡机。monesy蹦蹦跳跳地跑过去，从后面抱住hunter的腰：“表哥表哥，今天煎蛋要溏心的哦～”hunter被她吓了一跳，手里的铲子差点掉下来，无奈地笑道：“llya，你这样突然抱上来，蛋都要煎糊了。”
- L3 `title`（生成） — monesy吐了吐舌头，又凑到NiKo：“咖啡要加好多好多奶，llya怕苦～”NiKo揉了揉她的头发，宠溺地说：“知道啦，小公主的咖啡当然要甜甜的。”
- L4 `tellraw`（生成） — 早餐桌上，monesy一边咬着溏心蛋，一边晃着腿：“今天去游乐园，llya要坐三次摩天轮！还要吃棉花糖！”NiKo笑着递给她一片涂好果酱的面包：“好好好，都依你。不过吃完早餐得先把外套穿上，早上风大。”

## `skill/sun/noise/103.mcfunction`

- L1 `title`（生成） — “唔...llya再睡五分钟嘛...”monesy迷迷糊糊地睁开眼，嘟囔着：“可是被窝好暖和...妮妮抱抱才能起来～”说着伸出手，像只小猫一样往NiKo怀里钻。NiKo无奈地笑了笑，一把将她捞起来，轻轻拍了拍她的后背：“好啦好啦，抱抱就起来,不然一会亨特哥哥要来笑你喽。”
- L2 `title`（生成） — 厨房里飘着烤面包的香气，hunter正忙着煎蛋，NiKo在摆弄着咖啡机。monesy蹦蹦跳跳地跑过去，从后面抱住hunter的腰：“表哥表哥，今天煎蛋要溏心的哦～”hunter被她吓了一跳，手里的铲子差点掉下来，无奈地笑道：“llya，你这样突然抱上来，蛋都要煎糊了。”
- L3 `title`（生成） — monesy吐了吐舌头，又凑到NiKo：“咖啡要加好多好多奶，llya怕苦～”NiKo揉了揉她的头发，宠溺地说：“知道啦，小公主的咖啡当然要甜甜的。”
- L4 `tellraw`（生成） — 早餐桌上，monesy一边咬着溏心蛋，一边晃着腿：“今天去游乐园，llya要坐三次摩天轮！还要吃棉花糖！”NiKo笑着递给她一片涂好果酱的面包：“好好好，都依你。不过吃完早餐得先把外套穿上，早上风大。”

## `skill/sun/noise/104.mcfunction`

- L1 `title`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱
- L2 `title`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱
- L3 `title`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱
- L4 `tellraw`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱

## `skill/sun/noise/105.mcfunction`

- L1 `title`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱
- L2 `title`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱
- L3 `title`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱
- L4 `tellraw`（生成） — 啊熊大😱不吃牡丹😱哦😱一nia🥵阿列瑟捏捏V😱阿亚奇皮亚😱阔撒🥵嘎布多马克尼😱不列踢什捏😱咦！！！来了是吧！！🥵🥵瓦雷拉😱瓦雷拉😱

## `skill/sun/noise/106.mcfunction`

- L1 `title`（生成） — “唔...llya再睡五分钟嘛...”monesy迷迷糊糊地睁开眼，嘟囔着：“可是被窝好暖和...妮妮抱抱才能起来～”说着伸出手，像只小猫一样往NiKo怀里钻。NiKo无奈地笑了笑，一把将她捞起来，轻轻拍了拍她的后背：“好啦好啦，抱抱就起来,不然一会亨特哥哥要来笑你喽。”
- L2 `title`（生成） — “唔...llya再睡五分钟嘛...”monesy迷迷糊糊地睁开眼，嘟囔着：“可是被窝好暖和...妮妮抱抱才能起来～”说着伸出手，像只小猫一样往NiKo怀里钻。NiKo无奈地笑了笑，一把将她捞起来，轻轻拍了拍她的后背：“好啦好啦，抱抱就起来,不然一会亨特哥哥要来笑你喽。”
- L3 `title`（生成） — “唔...llya再睡五分钟嘛...”monesy迷迷糊糊地睁开眼，嘟囔着：“可是被窝好暖和...妮妮抱抱才能起来～”说着伸出手，像只小猫一样往NiKo怀里钻。NiKo无奈地笑了笑，一把将她捞起来，轻轻拍了拍她的后背：“好啦好啦，抱抱就起来,不然一会亨特哥哥要来笑你喽。”
- L4 `tellraw`（生成） — “唔...llya再睡五分钟嘛...”monesy迷迷糊糊地睁开眼，嘟囔着：“可是被窝好暖和...妮妮抱抱才能起来～”说着伸出手，像只小猫一样往NiKo怀里钻。NiKo无奈地笑了笑，一把将她捞起来，轻轻拍了拍她的后背：“好啦好啦，抱抱就起来,不然一会亨特哥哥要来笑你喽。”

## `skill/sun/noise/107.mcfunction`

- L1 `title`（生成） — ｿ關ｽ蜈･逋ｽ蜈皮噪豢樒ｩｴ荵倶ｸｭ 蜿ｯ謔ｲ逧・諢夊｢逧・蟆丞ｧ大ｨ倡鯵荳ｽ荳・ 蝨ｨ荳榊庄諤晁ｮｮ荵句嵜貍ｫ豁･逹 迢よｰ秘先ｸ蝉ｾｵ陏 迪ｫ蜆ｿ蜿大・蝌ｲ隨・ 譌莨第裏豁｢逧・幻莨壻ｸ・郤｢闌ｶ荵溷ｷｲ扈丞・蜃・ 蟆ｱ霑櫁ｿ呎ｨ｡讓｡邉顔ｳ顔噪諢剰ｯ・ｹ・ 豺｡蛹悶∵ｺ｢蜃ｺ 豺ｷ蜷亥惠荳襍ｷ 蜿ｪ譛我ｸ画律譛育噪譛亥ｽｱ 譏ｭ遉ｺ逹邇ｰ蝨ｨ逧・慮髣ｴ 隨醍捩逧・賢蜥ｪ 螯よｭ､貂ｩ譟・ 辷ｸ辷ｸ荵溷･ｽ縲∝ｦ亥ｦ井ｹ溽ｽ｢縲∝・驛ｽ荳埼
- L2 `title`（生成） — ｿ關ｽ蜈･逋ｽ蜈皮噪豢樒ｩｴ荵倶ｸｭ 蜿ｯ謔ｲ逧・諢夊｢逧・蟆丞ｧ大ｨ倡鯵荳ｽ荳・ 蝨ｨ荳榊庄諤晁ｮｮ荵句嵜貍ｫ豁･逹 迢よｰ秘先ｸ蝉ｾｵ陏 迪ｫ蜆ｿ蜿大・蝌ｲ隨・ 譌莨第裏豁｢逧・幻莨壻ｸ・郤｢闌ｶ荵溷ｷｲ扈丞・蜃・ 蟆ｱ霑櫁ｿ呎ｨ｡讓｡邉顔ｳ顔噪諢剰ｯ・ｹ・ 豺｡蛹悶∵ｺ｢蜃ｺ 豺ｷ蜷亥惠荳襍ｷ 蜿ｪ譛我ｸ画律譛育噪譛亥ｽｱ 譏ｭ遉ｺ逹邇ｰ蝨ｨ逧・慮髣ｴ 隨醍捩逧・賢蜥ｪ 螯よｭ､貂ｩ譟・ 辷ｸ辷ｸ荵溷･ｽ縲∝ｦ亥ｦ井ｹ溽ｽ｢縲∝・驛ｽ荳埼
- L3 `title`（生成） — ｿ關ｽ蜈･逋ｽ蜈皮噪豢樒ｩｴ荵倶ｸｭ 蜿ｯ謔ｲ逧・諢夊｢逧・蟆丞ｧ大ｨ倡鯵荳ｽ荳・ 蝨ｨ荳榊庄諤晁ｮｮ荵句嵜貍ｫ豁･逹 迢よｰ秘先ｸ蝉ｾｵ陏 迪ｫ蜆ｿ蜿大・蝌ｲ隨・ 譌莨第裏豁｢逧・幻莨壻ｸ・郤｢闌ｶ荵溷ｷｲ扈丞・蜃・ 蟆ｱ霑櫁ｿ呎ｨ｡讓｡邉顔ｳ顔噪諢剰ｯ・ｹ・ 豺｡蛹悶∵ｺ｢蜃ｺ 豺ｷ蜷亥惠荳襍ｷ 蜿ｪ譛我ｸ画律譛育噪譛亥ｽｱ 譏ｭ遉ｺ逹邇ｰ蝨ｨ逧・慮髣ｴ 隨醍捩逧・賢蜥ｪ 螯よｭ､貂ｩ譟・ 辷ｸ辷ｸ荵溷･ｽ縲∝ｦ亥ｦ井ｹ溽ｽ｢縲∝・驛ｽ荳埼
- L4 `tellraw`（生成） — ｿ關ｽ蜈･逋ｽ蜈皮噪豢樒ｩｴ荵倶ｸｭ 蜿ｯ謔ｲ逧・諢夊｢逧・蟆丞ｧ大ｨ倡鯵荳ｽ荳・ 蝨ｨ荳榊庄諤晁ｮｮ荵句嵜貍ｫ豁･逹 迢よｰ秘先ｸ蝉ｾｵ陏 迪ｫ蜆ｿ蜿大・蝌ｲ隨・ 譌莨第裏豁｢逧・幻莨壻ｸ・郤｢闌ｶ荵溷ｷｲ扈丞・蜃・ 蟆ｱ霑櫁ｿ呎ｨ｡讓｡邉顔ｳ顔噪諢剰ｯ・ｹ・ 豺｡蛹悶∵ｺ｢蜃ｺ 豺ｷ蜷亥惠荳襍ｷ 蜿ｪ譛我ｸ画律譛育噪譛亥ｽｱ 譏ｭ遉ｺ逹邇ｰ蝨ｨ逧・慮髣ｴ 隨醍捩逧・賢蜥ｪ 螯よｭ､貂ｩ譟・ 辷ｸ辷ｸ荵溷･ｽ縲∝ｦ亥ｦ井ｹ溽ｽ｢縲∝・驛ｽ荳埼

## `skill/sun/noise/108.mcfunction`

- L1 `title`（生成） — 我跟她讲柏拉图，讲量子纠缠，讲熵增定律，讲蝴蝶效应，讲黑暗森林，讲亚特兰蒂斯沉沦，讲人性的韬晦，讲灵魂的思考，讲加缪的荒诞哲学她可能不是很懂，但她愿意听我说她问我:黑洞里面是什么?平行时空的我们是怎样的?五维空间里我们是画么?如果世界是虚拟的你会认真生活么?自由意味着孤独 那你确定要独行么?如果爱带来痛苦 那你还去爱么?灵魂真的是人类的成年体么?她想和我在撒哈拉看星星坠落，想在雪山之颠坐一坐，在暴雨的森林里奔跑在午夜无人的街道骑行，想脱下鞋子穿过溪流，她说人群太吵理想太远，说人真矛盾，即渴望被理解又怕被看透，既然未来不可靠，对灵魂的执着就失去意义了。我否定永恒价值，却又引用芥川龙之介“真相只有一个?不真相有无数个”，引用佩索阿“万物于我都是诞的静寂。”，引用里尔克“有何胜利可言，挺住意味着一切”
- L2 `title`（生成） — 我跟她讲柏拉图，讲量子纠缠，讲熵增定律，讲蝴蝶效应，讲黑暗森林，讲亚特兰蒂斯沉沦，讲人性的韬晦，讲灵魂的思考，讲加缪的荒诞哲学她可能不是很懂，但她愿意听我说她问我:黑洞里面是什么?平行时空的我们是怎样的?五维空间里我们是画么?如果世界是虚拟的你会认真生活么?自由意味着孤独 那你确定要独行么?如果爱带来痛苦 那你还去爱么?灵魂真的是人类的成年体么?她想和我在撒哈拉看星星坠落，想在雪山之颠坐一坐，在暴雨的森林里奔跑在午夜无人的街道骑行，想脱下鞋子穿过溪流，她说人群太吵理想太远，说人真矛盾，即渴望被理解又怕被看透，既然未来不可靠，对灵魂的执着就失去意义了。我否定永恒价值，却又引用芥川龙之介“真相只有一个?不真相有无数个”，引用佩索阿“万物于我都是诞的静寂。”，引用里尔克“有何胜利可言，挺住意味着一切”
- L3 `title`（生成） — 我跟她讲柏拉图，讲量子纠缠，讲熵增定律，讲蝴蝶效应，讲黑暗森林，讲亚特兰蒂斯沉沦，讲人性的韬晦，讲灵魂的思考，讲加缪的荒诞哲学她可能不是很懂，但她愿意听我说她问我:黑洞里面是什么?平行时空的我们是怎样的?五维空间里我们是画么?如果世界是虚拟的你会认真生活么?自由意味着孤独 那你确定要独行么?如果爱带来痛苦 那你还去爱么?灵魂真的是人类的成年体么?她想和我在撒哈拉看星星坠落，想在雪山之颠坐一坐，在暴雨的森林里奔跑在午夜无人的街道骑行，想脱下鞋子穿过溪流，她说人群太吵理想太远，说人真矛盾，即渴望被理解又怕被看透，既然未来不可靠，对灵魂的执着就失去意义了。我否定永恒价值，却又引用芥川龙之介“真相只有一个?不真相有无数个”，引用佩索阿“万物于我都是诞的静寂。”，引用里尔克“有何胜利可言，挺住意味着一切”
- L4 `tellraw`（生成） — 我跟她讲柏拉图，讲量子纠缠，讲熵增定律，讲蝴蝶效应，讲黑暗森林，讲亚特兰蒂斯沉沦，讲人性的韬晦，讲灵魂的思考，讲加缪的荒诞哲学她可能不是很懂，但她愿意听我说她问我:黑洞里面是什么?平行时空的我们是怎样的?五维空间里我们是画么?如果世界是虚拟的你会认真生活么?自由意味着孤独 那你确定要独行么?如果爱带来痛苦 那你还去爱么?灵魂真的是人类的成年体么?她想和我在撒哈拉看星星坠落，想在雪山之颠坐一坐，在暴雨的森林里奔跑在午夜无人的街道骑行，想脱下鞋子穿过溪流，她说人群太吵理想太远，说人真矛盾，即渴望被理解又怕被看透，既然未来不可靠，对灵魂的执着就失去意义了。我否定永恒价值，却又引用芥川龙之介“真相只有一个?不真相有无数个”，引用佩索阿“万物于我都是诞的静寂。”，引用里尔克“有何胜利可言，挺住意味着一切”

## `skill/sun/noise/109.mcfunction`

- L1 `title`（生成） — 是的，在水经验，在最虚无的地方虚荣
- L2 `title`（生成） — 水是生命的基础。从生理功能看，水负责在血液中运输营养物质、调节体温、排出废物，同时润滑和缓冲关节。
- L3 `title`（生成） — “喝大水”指的是年轻人用大容量水壶（比如1.5升或2升的瓶子）替代小杯子，试图通过视觉上的“大目标”来督促自己多喝水。
- L4 `tellraw`（生成） — 薇欧拉（反手宫走两人后）：就像烟花🎇最后的闪耀✨昙花一现吸引所有人的目光🤬然后结束🔚我曾经也想要闪耀的☹️让大家露出笑容😀让低落的人也打起精神😂闪闪发光✨璀璨夺目✨越是努力想要发光✨就越会发现自己变成了冒牌货🥺虚假的温柔😟虚假的歌声🎶虚假的笑容😀虚假的光芒✨正牌货以外 全是冒牌货（绝望地在雨中跳舞💃）即便如此 大家开心的表情 欢呼声 让我成为了薇欧拉 所以冒牌货只能用冒牌货的方式去闪耀✨“像烟花一样 不让这一瞬间结束🎇”这句话 像觉悟一样 真的很喜欢😣其实😭我也想和大家对话的🤡

## `skill/sun/noise/11.mcfunction`

- L1 `title`（生成） — 心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️
- L2 `title`（生成） — 心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️
- L3 `title`（生成） — 心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️
- L4 `tellraw`（生成） — 心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️心脏好起来了，我要去跑步了🏃🏻‍♂️

## `skill/sun/noise/110.mcfunction`

- L1 `title`（生成） — 多地出台教育改革举措应对学龄人口梯次达峰，高中阶段学龄人口预计2029年迎来峰值。嵊泗中考改革实现普高愿读尽读，多地试点十二年一贯制贯通培养；各地新建改扩建高中、新增大量普高学位，还探索“潮汐学校”动态调配学位，盘活教育资源，缓解普职分流压力。‌‌
- L2 `title`（生成） — 学在校生规模在2023年达峰，初中阶段在2026年达峰，高中阶段将在2029年达峰，高等教育学龄人口将在2032年达峰。应对即将于2029年达峰的高中阶段学龄人口，加大教育资源的调配十分关键。为此，多地大力扩大普通高中资源。
- L3 `title`（生成） — 出生人口断崖危机即将烧到高中，不这样搞很多高中要倒闭
- L4 `tellraw`（生成） — 上学从来不是为了教育，是为了筛选，以前都是初中毕业，后来都是高中毕业，再后来大学扩招了，又都是本科毕业。再到00后，大部分人都是硕士毕业。然后呢？找到工作了吗？失业率多少？

## `skill/sun/noise/111.mcfunction`

- L1 `title`（生成） — 10月16日，陈奕迅宣布将于今年12月至明年2月在香港演艺学院歌剧院举行26场演唱会。该演唱会为其策划的大型唱片重录计划，每晚重唱不同专辑，每场约100分钟。为确保现场录音质量，观众进场前需封存手机，且不得跟唱、欢呼、鼓掌或交谈。‌‌
- L2 `title`（生成） — 被低咕咕嘎嘎的神作！被低咕咕嘎嘎的神作！被低咕咕嘎嘎的神作啊啊啊啊啊啊啊啊啊啊
- L3 `title`（生成） — 被低咕咕嘎嘎的神作！被低咕咕嘎嘎的神作！被低咕咕嘎嘎的神作啊啊啊啊啊啊啊啊啊啊
- L4 `tellraw`（生成） — 被低咕咕嘎嘎的神作！被低咕咕嘎嘎的神作！被低咕咕嘎嘎的神作啊啊啊啊啊啊啊啊啊啊从现有资料看，‌目前没有比全民K歌更火的专门K歌软件‌。它在多个排行榜里基本都排第一，比如应用宝称它是“国内最大的K歌平台”，还有榜单把它列为K歌软件第一名，并给出9.6亿下载量；百度百科也提到它在2016年底就登顶移动K歌类App榜首。‌‌

## `skill/sun/noise/112.mcfunction`

- L1 `title`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪
- L2 `title`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪
- L3 `title`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪
- L4 `tellraw`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪

## `skill/sun/noise/113.mcfunction`

- L1 `title`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪
- L2 `title`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪
- L3 `title`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪
- L4 `tellraw`（生成） — 哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪哇肉铺子😪

## `skill/sun/noise/114.mcfunction`

- L1 `title`（生成） — 想靠全民K歌火起来，核心不是“等推荐”，而是‌把作品变成有记忆点的内容，并主动运营互动‌。平台更愿意把流量给活跃、有特色、能留住人的账号。
- L2 `title`（生成） — 近日，安徽一40岁喜婆婆在儿子婚礼上因颜值太高爆火出圈，却遭网友嘲讽抢风头及吐槽其子颜值。面对争议，喜婆婆发文怒怼网友，直言“我忍你们很久了”，呼吁勿捧一踩一，感叹流量是把双刃剑。‌‌
- L3 `title`（生成） — 近日，安徽一40岁喜婆婆在儿子婚礼上因颜值太高爆火出圈，却遭网友嘲讽抢风头及吐槽其子颜值。面对争议，喜婆婆发文怒怼网友，直言“我忍你们很久了”，呼吁勿捧一踩一，感叹流量是把双刃剑。‌‌
- L4 `tellraw`（生成） — 你说老黄假死只为4天打完gta6我觉得太过浮夸，但是如果是为了体验学马新角色冰渡香名江我又觉得老黄的确是个有品味的人‌‌玩神玩神你是不是来我学校了，今天学校里面一股猪饲料的味道，这不就是古代人说的兵马未动粮草先行吗...

## `skill/sun/noise/115.mcfunction`

- L1 `title`（生成） — 经典，什么都要杠，然后呢？引流过来被魔改成各种网红神人歌吗？我可不想刷着刷着蹦出来个魔改过的好听的曲子。怎么？评论你也管上了？杠精收收味
- L2 `title`（生成） — 《我的世界》是一款3D第一人称沙盒游戏。玩家可以在三维空间中自由地创造和破坏不同种类的方块，用想象力建立并探索一个专属于玩家的世界。游戏画风独特，主打积木马赛克风。游戏里玩家可以在单人或多人模式中通过摧毁或创造方块以创造精妙绝伦的建筑物和艺术，或者通过收集物品探索地图来完成游戏的主线任务，通过自己创造的作品来体验上帝般的感觉。
- L3 `title`（生成） — 《我的世界》是一款3D第一人称沙盒游戏。玩家可以在三维空间中自由地创造和破坏不同种类的方块，用想象力建立并探索一个专属于玩家的世界。游戏画风独特，主打积木马赛克风。游戏里玩家可以在单人或多人模式中通过摧毁或创造方块以创造精妙绝伦的建筑物和艺术，或者通过收集物品探索地图来完成游戏的主线任务，通过自己创造的作品来体验上帝般的感觉。
- L4 `tellraw`（生成） — 《我的世界》是一款3D第一人称沙盒游戏。玩家可以在三维空间中自由地创造和破坏不同种类的方块，用想象力建立并探索一个专属于玩家的世界。游戏画风独特，主打积木马赛克风。游戏里玩家可以在单人或多人模式中通过摧毁或创造方块以创造精妙绝伦的建筑物和艺术，或者通过收集物品探索地图来完成游戏的主线任务，通过自己创造的作品来体验上帝般的感觉。

## `skill/sun/noise/116.mcfunction`

- L1 `title`（生成） — 《植物大战僵尸》是一款极富策略性的小游戏。可怕的僵尸即将入侵，每种僵尸都有不同的特点，例如铁桶僵尸拥有极强的抗击打能力，矿工僵尸可以挖地道绕过种植在土壤表面的植物等。玩家防御僵尸的方式就是栽种植物。49种植物每种都有不同的功能，例如樱桃炸弹可以和周围一定范围内的所有僵尸同归于尽，而食人花可以吃掉最靠近自己的一只僵尸。玩家可以针对不同僵尸的弱点来合理地种植植物，这也是胜利的诀窍。游戏根据玩法不同分为五种游戏模式：冒险模式、迷你模式、解谜模式、生存模式、禅境花园。加之黑夜、屋顶、浓雾以及泳池之类的障碍增加了其挑战性该游戏近乎永无止境。
- L2 `title`（生成） — 《植物大战僵尸》是一款极富策略性的小游戏。可怕的僵尸即将入侵，每种僵尸都有不同的特点，例如铁桶僵尸拥有极强的抗击打能力，矿工僵尸可以挖地道绕过种植在土壤表面的植物等。玩家防御僵尸的方式就是栽种植物。49种植物每种都有不同的功能，例如樱桃炸弹可以和周围一定范围内的所有僵尸同归于尽，而食人花可以吃掉最靠近自己的一只僵尸。玩家可以针对不同僵尸的弱点来合理地种植植物，这也是胜利的诀窍。游戏根据玩法不同分为五种游戏模式：冒险模式、迷你模式、解谜模式、生存模式、禅境花园。加之黑夜、屋顶、浓雾以及泳池之类的障碍增加了其挑战性该游戏近乎永无止境。
- L3 `title`（生成） — 《植物大战僵尸》是一款极富策略性的小游戏。可怕的僵尸即将入侵，每种僵尸都有不同的特点，例如铁桶僵尸拥有极强的抗击打能力，矿工僵尸可以挖地道绕过种植在土壤表面的植物等。玩家防御僵尸的方式就是栽种植物。49种植物每种都有不同的功能，例如樱桃炸弹可以和周围一定范围内的所有僵尸同归于尽，而食人花可以吃掉最靠近自己的一只僵尸。玩家可以针对不同僵尸的弱点来合理地种植植物，这也是胜利的诀窍。游戏根据玩法不同分为五种游戏模式：冒险模式、迷你模式、解谜模式、生存模式、禅境花园。加之黑夜、屋顶、浓雾以及泳池之类的障碍增加了其挑战性该游戏近乎永无止境。
- L4 `tellraw`（生成） — 《植物大战僵尸》是一款极富策略性的小游戏。可怕的僵尸即将入侵，每种僵尸都有不同的特点，例如铁桶僵尸拥有极强的抗击打能力，矿工僵尸可以挖地道绕过种植在土壤表面的植物等。玩家防御僵尸的方式就是栽种植物。49种植物每种都有不同的功能，例如樱桃炸弹可以和周围一定范围内的所有僵尸同归于尽，而食人花可以吃掉最靠近自己的一只僵尸。玩家可以针对不同僵尸的弱点来合理地种植植物，这也是胜利的诀窍。游戏根据玩法不同分为五种游戏模式：冒险模式、迷你模式、解谜模式、生存模式、禅境花园。加之黑夜、屋顶、浓雾以及泳池之类的障碍增加了其挑战性该游戏近乎永无止境。

## `skill/sun/noise/117.mcfunction`

- L1 `title`（生成） — 月嫂就是‌母婴护理师‌，专门在产后一个月左右照顾产妇和新生儿的专业人员，得持证上岗，服务内容包括营养配餐、心理疏导、清洁护理这些。‌‌
- L2 `title`（生成） — 母婴护理师（外文名：MOM & BABY AFTER BIRTH CAREGIVER），俗称“月嫂”，是从事产妇与新生儿护理服务的专业人员，服务内容包括营养配餐、心理疏导、清洁护理等，服务期通常为新生儿出生后一个月。从业人员需持证上岗，服务形式涵盖4小时和24小时入户照料。
- L3 `title`（生成） — Our antibodies can be validated in a large number of functional assays, including IF, IHC, WB, ChIP, ChIP-seq, and KO.
- L4 `tellraw`（生成） — ABclonal基于先进的抗体开发技术平台，研发并提供15,000多种不同靶标的单克隆和多克隆抗体。现有目录产品涉及生命科学基础与转化研究的主要领域，包括细胞生物学、肿瘤、免疫与炎症、表观遗传学和转录调控、代谢与内分泌、衰老、心血管、干细胞和发育、神经科学、蛋白质翻译后修饰等，还提供病理学研究与伴随诊断特色抗体。

## `skill/sun/noise/118.mcfunction`

- L1 `title`（生成） — Specifically designed for large CUVs, full-size SUVs, and Pickups, the BFGoodrich Advantage Control HT tire gives you the peace of mind to roam confidently. Designed to deliver all-season traction and everyday control, the BFGoodrich Advantage Control HT tire is backed by 150 years of brand credibility.
- L2 `title`（生成） — 照顾宝宝‌：喂奶拍嗝、洗澡抚触、脐部护理、黄疸观察、早教互动这些日常护理。
- L3 `title`（生成） — The reinforced all-season truck tire designed to meet your business needs.
- L4 `tellraw`（生成） — 卧槽！你TM是总裁了呀仁勋！卧槽！仁勋！哭吧！大声哭吧！把你所有的委屈都哭出来吧！仁勋！卧槽！仁勋！我也TM的没忍住啊仁勋！（哭腔）没有你这英伟达真赢不了啊！你真TM牛逼啊！我也TM的忍不住了！特朗普是TM完蛋了！卧槽，你TM是总裁，我TM是真没想到！我靠也给我看热泪盈眶了呀！

## `skill/sun/noise/119.mcfunction`

- L1 `title`（生成） — Manage, store, and create secure passwords with Google Password Manager and easily sign in to sites in your Chrome browser and …
- L2 `title`（生成） — Ready to upgrade your security? Keep your logins locked down with our 2025 best password manager apps for PC, Mac, …
- L3 `title`（生成） — Actress Hayden Panettiere was found in cardiac arrest prior to her death, the Greenville County Coroner's Office said in …
- L4 `tellraw`（生成） — 本体、ヘルプ、関連ファイルを1ファイルにまとめたインストーラおよび実行ファイルのzip圧縮ファイル。インストール後に最新実行ファイルで上書きしても正しく動作します。

## `skill/sun/noise/12.mcfunction`

- L1 `title`（生成） — 毒蛇的毒毒毒蛇🐍，毒蛇会不会被毒死☠️用蜜蜂的蜜蜜蜜蜂🍯，蜜蜂会不会被蜜死😱用奶牛的牛牛牛奶🥛，奶牛会不会被牛死🤯
- L2 `title`（生成） — 用风扇的扇扇风扇🌬️，风扇会不会感冒🤧用细菌的菌杀细菌🦠，细菌会不会被杀死💀口罩的罩罩口罩😷，口罩会不会被罩到😱用冰棒的棒棒棒冰🍧，棒冰会不会被冰化😱用WiFi的fifiWiFi📶，WiFi会不会被fiwi🤯
- L3 `title`（生成） — Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？
- L4 `tellraw`（生成） — 毒蛇的毒毒毒蛇🐍，毒蛇会不会被毒死☠️用蜜蜂的蜜蜜蜜蜂🍯，蜜蜂会不会被蜜死😱用奶牛的牛牛牛奶🥛，奶牛会不会被牛死🤯Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？Ö哦？

## `skill/sun/noise/120.mcfunction`

- L1 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L2 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L3 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L4 `tellraw`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦

## `skill/sun/noise/121.mcfunction`

- L1 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L2 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L3 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L4 `tellraw`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦

## `skill/sun/noise/122.mcfunction`

- L1 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L2 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L3 `title`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦
- L4 `tellraw`（生成） — 忒乐忒乐邦邦娜巴拉尼 ，卡特克贝贝呗，普啾噔得了噔得了嘛哈嘛哈，尼哈啦尼哈啦喵，忒嘣了忒嘣了卡拉卡拉灵，夏喀勒哦哦哦哦，啊喔汪汪喵喵喵喵哦

## `skill/sun/noise/123.mcfunction`

- L1 `title`（生成） — Beautiful and delicate, sakura is what the Japanese call cherry blossoms! These dainty flowers range from white to deep, elegant pink to a slight red. When they float in the breeze, they create an exquisite atmosphere!
- L2 `title`（生成） — Heart failure is a clinical syndrome with signs and symptoms from underlying cardiac abnormality and evidence of pulmonary or systemic congestion on laboratory testing or other objective findings (Bozkurt et al. in Eur J Heart Fail 23:352–380, 2021). Heart failure with reduced ejection fraction (HFrEF), when heart failure is due to underlying reduction in ejection fraction to ≤ 40. The goal of this review is to briefly describe the mechanisms and benefits of the various pharmacological interventions described in the 2022 AHA/ACC/HFSA Guidelines focusing on Stage C: Symptomatic Heart Failure HFrEF, while providing basic guidance on safe use of these medications.
- L3 `title`（生成） — Want to enjoy a little sakura magic all year round? Check out our Sakura Collection at Blippo for some cherry blossom-inspired cuteness!
- L4 `tellraw`（生成） — 毎日の小さな一歩が未来の大きな変化につながるからこそ、完璧である必要はなく、ただ昨日の自分より少しだけ前へ進むことを意識して、焦らずに他人と比べることなく自分のペースで歩み続ければ、あなたが積み重ねてきた努力は必ずどこかで花開き、やがて自分でも気づかなかったような新しい景色へとつながっていくはずです。

## `skill/sun/noise/124.mcfunction`

- L1 `title`（生成） — 我是cs新人，我坐好了，请问cs里面有没有什么门票巨贵，瑞士轮bo1也要圈钱，见面会虚假宣传，只让你做塑料椅子，电脑里没有游戏，第一天开赛就推迟一个半小时，全国营销但版权只在dy播比赛？
- L2 `title`（生成） — 致敬梦限大最好的五个人:啥子，啥子，张雪峰，豆包，未入团
- L3 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去
- L4 `tellraw`（生成） — 人は誰しも、思い通りにいかない日や、自分に自信を持てない瞬間があるものですが、そんなときこそ立ち止まって深呼吸をして、これまで乗り越えてきた数え切れないほどの小さな困難を思い出してみてください。あなたが今日まで諦めずに続けてきたこと、人知れず積み重ねてきた努力、そして何度失敗してもまた立ち上がってきたその姿は、決して無駄ではなく、確実にあなたの力になっています。結果が出るまでに時間がかかっても構いませんし、周りと比べて遅れているように感じても構いません。

## `skill/sun/noise/125.mcfunction`

- L1 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去
- L2 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去
- L3 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去
- L4 `tellraw`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去

## `skill/sun/noise/126.mcfunction`

- L1 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去
- L2 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去
- L3 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去
- L4 `tellraw`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去

## `skill/sun/noise/127.mcfunction`

- L1 `title`（生成） — 怀念最好的五个人∶千早爱烟☁️，偷摸Rain🌧️，长期监视🏹，疯穿箱子📦，ro叶睦
- L2 `title`（生成） — 监哥我求你了，我这辈子就求你这一次，你把寒王宫了吧，或者带着寒王把faze宫了吧😭
- L3 `title`（生成） — ＠法国机长shox: 哟 这不是faze吗 要不要顺路带你们一程😂
- L4 `tellraw`（生成） — 十日草輔による日本の漫画作品で、2017年からWEBコミックサイト「マンガハック」で連載が始まり、後に紙媒体でも刊行されているファンタジー漫画です。物語の主人公は、巨人の王家に生まれながらも体が小さく、力も弱く、さらに耳が聞こえず言葉も話せない王子のボッジです。周囲からは「王には向かない」と見下されながらも、ボッジは亡き母との約束を胸に、誰よりも優しい心と勇気を持って王になることを目指します。彼の最初の友であり理解者となるのが、影一族の生き残りであるカゲで、二人は互いに支え合いながら様々な試練に立ち向かっていきます。

## `skill/sun/noise/128.mcfunction`

- L1 `title`（生成） — 哥，你太帅了，每天去卡店就玩那个抽5张卡然后看着手牌不停搓搓搓的卡片游戏，对面一直在摆弄卡片，你就在那冷酷地看着他，然后到你的回合直接就跟握手了。实在是太酷了，我也要入坑和你一起玩！
- L2 `title`（生成） — 有没有那种25年卡托输蜜蜂发明抱团论，蜜蜂王朝骂载物抱团，8月载物鞭jee发动大远征给载物控分刷数字，年底个人荣誉比不过图数比不过但南孚布达佩斯一战定top1，26年科隆major无教练输前说解放全队火力，输后说有教练必定能赢，完赛剥夺猎鹰major冠军，主队无冕冠军，新赛季二连冠贷款王朝，主队控图全网洗地，赢了本质top0清算对手，输了状态不好身体不好队友拉跨教练拉跨逆风反清扫转鹰美，并把上述所有事情全部岁月史书 m成鹰美先干，自称人多且纯良，最不爱逆风反清最不爱攻击队友的粉丝群体呢
- L3 `title`（生成） — 妮蔻：人非生鲜，熟能无锅……凯瑞甘：知错能改，善摸大烟……麻绳：中国有个圣贤曾经说过……载物：厚德载物，我或许是圣贤……
- L4 `tellraw`（生成） — 今天打Valorant玩了把 clove，eco局起了把digo对面sova在我面前popingswing，我惰性瞄准了只能先缩回elbow，还好我昨晚点了aimlab,看了 something POV用了aspas睡姿，用了t3的移动补偿接着广西步最后以smoggy瞄准，demon1握姿，aspas身法，zmjjkk呼吸频率，剑匠涩垫1600*0.1卓威600hz 8k回报率1568x1080真实拉伸磁轴0.001socd电磁微动鼠标 通过扳机纪律把对面打失瞄了

## `skill/sun/noise/13.mcfunction`

- L1 `title`（生成） — 你不能把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，
- L2 `title`（生成） — 你不能把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，
- L3 `title`（生成） — 你不能把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，
- L4 `tellraw`（生成） — 你不能把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，把坏的说成好的，把好的说成坏的，

## `skill/sun/noise/14.mcfunction`

- L1 `title`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」💃一💃团💃混💃乱💃全💃明💃星💃Chan🥁Chan🥁Chan🥁 BanGDreamChan
- L2 `title`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」💃一💃团💃混💃乱💃全💃明💃星💃Chan🥁Chan🥁Chan🥁 BanGDreamChan
- L3 `title`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」💃一💃团💃混💃乱💃全💃明💃星💃Chan🥁Chan🥁Chan🥁 BanGDreamChan
- L4 `tellraw`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」

## `skill/sun/noise/15.mcfunction`

- L1 `title`（生成） — 我听说古代有仁德的人，是从来不会在考试之前竭力复习的。把别人没有的知识装到自己的脑子里，岂不是贪婪而自私的吗？
- L2 `title`（生成） — 考试的时候脑子里的答案像流水一样涌出，得到的成绩是众人中的冠军，这难道不是故意出风头的体现吗？
- L3 `title`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。
- L4 `tellraw`（生成） — 哈弗必吃剩饭，被动进行几米航天哈几米慢波猛攻区得吃哈几米慢波鼠鼠得吃几米航天跑都得吃，哈哈币，为了点哈哈币，连人性都不要了，冷飞云老公区组队跳一跳，嗨皮牛叶威龙说太帅了，然后一个喷气加跳拉三角大手子结合，然后红狼一个三连手炮将滑铲走了两个敌人，然后麦小文说我雷雷给撞了，然后说坚持一下，然后冉凤一在后面吃东西，三角洲大手指结合啊，我是老鼠，我是鼠鼠，三角中鼠，大坝监狱他不吃。

## `skill/sun/noise/16.mcfunction`

- L1 `title`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。
- L2 `title`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。
- L3 `title`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。
- L4 `tellraw`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。

## `skill/sun/noise/17.mcfunction`

- L1 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍
- L2 `title`（生成） — 粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸
- L3 `title`（生成） — 你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭
- L4 `tellraw`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸张雪峰你替我扛起🤓如果有一天我走得很远🙂也会想起那间教室的光线🤨桌子旁，说别怕吃苦😇说这条路总会有人走出去

## `skill/sun/noise/18.mcfunction`

- L1 `title`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。
- L2 `title`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。
- L3 `title`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。
- L4 `tellraw`（生成） — 文案喵：我一努力就全员内卷喵，我一上学就学历贬值喵，我一毕业就经济下行喵，我一工作就大环境差喵。时代的红利一点没吃到，时代的黑利一个没躲掉。生活没有放弃我，但也没有放过我。在我被捶打的弹嫩软糯时，我发现老天终于对我睁一只眼闭一只眼了。后来才知道，老天是在架狙喵。

## `skill/sun/noise/19.mcfunction`

- L1 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L2 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L3 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L4 `tellraw`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺

## `skill/sun/noise/2.mcfunction`

- L1 `title`（生成） — 他阳痿的时候，是我最爱他的时候，他会让我等一等，别着急。
- L2 `title`（生成） — 他在药效发作前会跟我讲柏拉图，讲量子纠缠，讲熵增定律，讲蝴蝶效应，讲黑暗森林，讲亚特兰蒂斯沉沦，讲人性的韬晦，讲灵魂的思考，讲加缪的荒诞哲学我可能不是很懂，但我愿意听他说他问我:黑洞里面是什么?平行时空的我们是怎样的?五维空间里我们是画么?如果世界是虚拟的你会认真生活么?
- L3 `title`（生成） — 自由意味着孤独 那你确定要独行么?如果爱带来痛苦 那你还去爱么?灵魂真的是人类的成年体么?她想和我在撒哈拉看星星坠落，想在雪山之颠坐一坐，在暴雨的森林里奔跑在午夜无人的街道骑行，想脱下鞋子穿过溪流，她说人群太吵理想太远，说人真矛盾，即渴望被理解又怕被看透，既然未来不可靠，对灵魂的执着就失去意义了。
- L4 `tellraw`（生成） — 他否定永恒价值，却又引用芥川龙之介“真相只有一个?不真相有无数个”，引用佩索阿“万物于我都是诞的静寂。”，引用里尔克“有何胜利可言，挺住意味着一切” 。阳痿真是男人的福报，在等药效的时候，我看到了这个世界男人应该有的样子。

## `skill/sun/noise/20.mcfunction`

- L1 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L2 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L3 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L4 `tellraw`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺

## `skill/sun/noise/21.mcfunction`

- L1 `title`（生成） — Δ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋ
- L2 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L3 `title`（生成） — 摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺摸呀🫳😺摸呀🫳😺使劲摸呀🫳😺
- L4 `tellraw`（生成） — Δ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋΔ洨洲鼺鼺夶壩監獄哈俿幣阣剰飯非洲徔煋機宻航天哈吉米漫波猛撃區嘚阣哈基米曼波鼺鼺嘚阣機宻航天跑刀嘚阣哈哈幣為ㄋ點哈哈幣練亾性嘟卟崾ㄋ

## `skill/sun/noise/22.mcfunction`

- L1 `title`（生成） — 退一万步讲，你就不能一手抓绩点，一手抓竞赛，一手抓保研，一手抓考研，一手抓直博，一手抓复试，一手抓教资，一手抓考公，一手抓考编，一手抓选调，一手抓国考，一手抓省考，一手抓军考，一手抓文考，一手抓法考，一手抓留学，一手抓雅思，一手抓托福，一手抓实习，一手抓面试，一手抓秋招，一手抓春招，一手抓创业，一手抓毕设，一手抓恋爱，一手抓工作，一手抓读书，一手抓做饭，一手抓洗碗吗？
- L2 `title`（生成） — 然而吊诡的是，我从你的个体表征中，窥见一种后现代式的身份流动性，却又难以解构其滥觞所在，或许是你的这种后设为先验式的脱域，导致了我的经验视景与想象集合的矛盾
- L3 `title`（生成） — 这也形成了你超克于建构之外的张力我想此刻我对你作符号化的悬置——抑或是规训下的擅自让渡——无疑是一种亵渎
- L4 `tellraw`（生成） — 讲解讲解😰讲解师汪警卫🤔全面战争模拟器😂巨大格调很美味🤩可御风雪可燃冰🧊️像素方块的硬核才是王道😤你的卡通滚木根本没技巧💩古镇星吃闹吃的格调😍一直烦串不串😡9191786767😎滚木滚木滚木滚木滚木滚木滚木滚木滚木滚木😈

## `skill/sun/noise/23.mcfunction`

- L1 `title`（生成） — 不要再何意味了！何意味是何意味研制的新型何意味！何意味往你的手机里安装大炮，当你何意味时大炮就会被引燃，真是何意味！美国研发的ai何意味机器人会自动生成何意味，不费任何人力就能让你的孩子何意味。
- L2 `title`（生成） — 现在的孩子竟然何意味可见何意味已经何意味了中国何意味的心灵，你的孩子已经失去了何意味能力！
- L3 `title`（生成） — 何意味多有何意味元素，引导何意味走向何意味，残害何意味和何意味！让你的孩子有何意味倾向！其实这些都是何意味的诡计！如果现在的何意味打的都是这种东西，以后我们的国家怎么会有何意味之材？
- L4 `tellraw`（生成） — 不要再何意味了！何意味是何意味研制的新型何意味！何意味往你的手机里安装大炮，当你何意味时大炮就会被引燃，真是何意味！美国研发的ai何意味机器人会自动生成何意味，不费任何人力就能让你的孩子何意味。现在的孩子竟然何意味可见何意味已经何意味了中国何意味的心灵，你的孩子已经失去了何意味能力！坚决抵制何意味，坚决抵制何意味！如果你认同我的何意味，请何意味出去，转告你的何意味，不要再何意味了，抵制何意味！！！！

## `skill/sun/noise/24.mcfunction`

- L1 `title`（生成） — 于找到了😍平静、祥和、安宁、恬静、悠然、安谧、温润、闲适、澄澈、和煦、静好、恬淡，令人向往、令人沉醉、令人心安、令人动容、令人惬意、令人神往、令人沉醉、令人怡然、令人眷恋看见这个，我没有划走的想法，像是新生的婴儿第一次看见蒙娜丽莎一样，我的眼中只有敬畏，想一直观摩下去……在我们眼里它并非遥不可及的神明，而是枕边耳语的恋人。宁静，祥和，平静，祥和，令人喜悦这已经具有了某种神性了 我仿佛听到了世界的回响 这是上帝在召唤我们 我已经开始为我们祈祷这个视频让我想起了童年。多么宁静，祥和，令人向往 。 他们到底想走到哪里，我一直在想，也许这个问题我一辈子也不会想明白，他们就这样漫无目的的走啊走啊，走到身边的人都逐渐老去，走到花开花落路边的树绿了又黄了，也许时间是有尽头的，宇宙热寂的那一刻，他们就不会再走了吧灰霧慢慢收攏，在暗裡絞成一條條鬆軟的長帶，帶身爬滿不停閃爍的符號 ⌱ ⌴ ⍋，锟斤拷 燙燙燙䞃䟔䠗䡅???�。
- L2 `title`（生成） — 现在的孩子竟然何意味可见何意味已经何意味了中国何意味的心灵，你的孩子已经失去了何意味能力！
- L3 `title`（生成） — 何意味多有何意味元素，引导何意味走向何意味，残害何意味和何意味！让你的孩子有何意味倾向！其实这些都是何意味的诡计！如果现在的何意味打的都是这种东西，以后我们的国家怎么会有何意味之材？
- L4 `tellraw`（生成） — 于找到了😍平静、祥和、安宁、恬静、悠然、安谧、温润、闲适、澄澈、和煦、静好、恬淡，令人向往、令人沉醉、令人心安、令人动容、令人惬意、令人神往、令人沉醉、令人怡然、令人眷恋看见这个，我没有划走的想法，像是新生的婴儿第一次看见蒙娜丽莎一样，我的眼中只有敬畏，想一直观摩下去……在我们眼里它并非遥不可及的神明，而是枕边耳语的恋人。宁静，祥和，平静，祥和，令人喜悦这已经具有了某种神性了 我仿佛听到了世界的回响 这是上帝在召唤我们 我已经开始为我们祈祷这个视频让我想起了童年。多么宁静，祥和，令人向往 。 他们到底想走到哪里，我一直在想，也许这个问题我一辈子也不会想明白，他们就这样漫无目的的走啊走啊，走到身边的人都逐渐老去，走到花开花落路边的树绿了又黄了，也许时间是有尽头的，宇宙热寂的那一刻，他们就不会再走了吧灰霧慢慢收攏，在暗裡絞成一條條鬆軟的長帶，帶身爬滿不停閃爍的符號 ⌱ ⌴ ⍋，锟斤拷 燙燙燙䞃䟔䠗䡅???�

## `skill/sun/noise/25.mcfunction`

- L1 `title`（生成） — 我呜哩耶嘿哈撒给😀😀😀我是废废已废废😇😇😇挺好的一段前半生🤩🤩🤩让我造稀碎😵😵😵忘了曾经人前显贵背后遭的罪😎😎😎坐在炕头🧘‍♀️🧘‍♀️🧘‍♀️喝着闷酒🍻🍻🍻唱着伤心泪😭😭😭
- L2 `title`（生成） — 为云MaaS模型即服务的按需计费周期将由按小时结算变更为每5分钟为一个结算周期，每5分钟结算时，由扣费精度产生的抹零金额，将于次月月初统一补扣。
- L3 `title`（生成） — 本次调整仅优化计费周期与结算方式，不改变产品官网单价。结算频次提升后，单小时消费明细条目将由1条增至12条，若您通过 OBS 订阅消费明细，接收的数据量也会相应增加。
- L4 `tellraw`（生成） — 我呜哩耶嘿哈撒给😀😀😀我是废废已废废😇😇😇挺好的一段前半生🤩🤩🤩让我造稀碎😵😵😵忘了曾经人前显贵背后遭的罪😎😎😎坐在炕头🧘‍♀️🧘‍♀️🧘‍♀️喝着闷酒🍻🍻🍻唱着伤心泪😭😭😭

## `skill/sun/noise/26.mcfunction`

- L1 `title`（生成） — 我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭
- L2 `title`（生成） — 我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭
- L3 `title`（生成） — 我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭
- L4 `tellraw`（生成） — 我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭我炸了😨我崩了😥我节奏全乱了🥺我好急😰我好难受😔我下回合就死😭

## `skill/sun/noise/27.mcfunction`

- L1 `title`（生成） — 原本希望进入课题组后，您能够提供更有深度的指导，帮助我快速提升科研能力。在我们这个领域，仅仅完成常规指导是不够的。
- L2 `title`（生成） — 其实，我对您作为导师的表现是有些失望的。当初选择您作为我的导师，是基于您学术背景和以往学生的反馈。
- L3 `title`（生成） — 您是否具备系统性的培养思维？您的指导方式的价值点在哪里？是否形成了独特的培养体系？与其他导师相比，您的差异化优势是什么？是否沉淀了一套可复用的培养方法论？
- L4 `tellraw`（生成） — 为什么是您来指导我，其他导师不能替代吗？您需要展现独立的学术判断力，而不是简单地套用常规培养模式。我不需要按部就班的指导，它应该包含创新性的学术洞察。后续，希望您在组会中展现更深层的思考，我希望看到您对学术方向的把握，而不仅仅是进度督促。另外，提醒一下，您近期的学术指导在我们课题组是有些不足的。如果再这样下去，我不能保证您能维持良好的学术声誉。

## `skill/sun/noise/28.mcfunction`

- L1 `title`（生成） — 其实，我对您作为导师的表现是有些失望的。当初选择您作为我的导师，是基于您学术背景和以往学生的反馈。
- L2 `title`（生成） — 我原本希望进入课题组后，您能够提供更有深度的指导，帮助我快速提升科研能力。在我们这个领域，仅仅完成常规指导是不够的。您是否具备系统性的培养思维？您的指导方式的价值点在哪里？是否形成了独特的培养体系？
- L3 `title`（生成） — 与其他导师相比，您的差异化优势是什么？是否沉淀了一套可复用的培养方法论？为什么是您来指导我，其他导师不能替代吗？您需要展现独立的学术判断力，而不是简单地套用常规培养模式。我不需要按部就班的指导，它应该包含创新性的学术洞察。
- L4 `tellraw`（生成） — 后续，希望您在组会中展现更深层的思考，我希望看到您对学术方向的把握，而不仅仅是进度督促。另外，提醒一下，您近期的学术指导在我们课题组是有些不足的。如果再这样下去，我不能保证您能维持良好的学术声誉。

## `skill/sun/noise/29.mcfunction`

- L1 `title`（生成） — 其实你只需要，了解对面的卡组构成，会小骷髅冰豆完美解吹箭投矛喂哥地狱龙
- L2 `title`（生成） — 超骑激活，会世界名画，会滚木火球卡气球猪抬手，会滚木卡防守大小皮卡抬手，懂得看后置侧边前置筒落点
- L3 `title`（生成） — 意识挡桥公主，加农炮异路位，防震位，懂得桥头跳猪拉扯
- L4 `tellraw`（生成） — 超骑激活，会世界名画，会滚木火球卡气球猪抬手，会滚木卡防守大小皮卡抬手，懂得看后置侧边前置筒落点最关键懂得火球预判，滚木预判，两个手同时放牌等等等等的一点点简单技术，再有不被等压的卡等，一点点抗压的心就能玩了，非常简单非常强势

## `skill/sun/noise/3.mcfunction`

- L1 `title`（生成） — 雷德王还有三个小时降临地球，世界各大媒体平台将这条消息传唤的沸沸扬扬。他的到来，是救赎还是毁灭，我无从得知，众说纷纭，我只想先吃个汉堡吧。宇宙无穷，人生微渺，我从一无所有中来，自当归于虚无，唯独让我牵挂难以忘下执念的，便是学校的汉堡了。
- L2 `title`（生成） — 汉堡不大，面包很干，初相识于三年前，我年少，它缥缈，浅尝一口。“哇”！很好吃。可惜后来吃饭时间越来越晚，与曾经的挚爱想重逢却要隔着人山人海，我等了一次又一次。可惜不悔梦归处，只恨太思念。不知什么时候起，汉堡的肉饼变成了自制小牛肉，诚然多了一份人情味，少了一份预制感，但干燥的触感与同样发干的面饼相结合，让我失去了对其往日的热爱，或者他也不能称之为那个他了。
- L3 `title`（生成） — 校门口的餐车最近上了汉堡，用的和学校同样的佐料，不过是曾经的，面饼一样的干。早上考试我又饿又渴，买了个汉堡。更渴了！！！可宇宙苍茫，谁又能主宰学校的汉堡呢？其实世间一切自有定数。我不信奉佛陀，自我信仰上帝，也许那全知全能的主会将仁爱的汉堡撒下大地，在我活着，或在我死后。雷德王降临了，在维多利亚港。没有谈判，硝烟中，炮火轰鸣中，世界褪去了色彩。
- L4 `tellraw`（生成） — 我到了，因为我必须来，作为新时代新青年，肩负历史使命与伟大复兴负担，拯救世界，舍我其谁？可站在雷德王脚下那一刻，我才意识到自己多弱小，他比自由女神像还要大。尽管我没去过美国，但我刷过视频。雷德王停下了进攻的脚步，低头看我，示意我把手给他，我不敢拒绝，却也止不住的颤抖。原来他是要我手中的汉堡啊。看来无论何等高级的生命终归无法抵御汉堡的诱惑。一颗子弹贯穿我的胸膛，临死前，耳畔传来的话语，在说我通敌，哈哈哈哈哈，雷德王，我开始理解你了。不过，突然…好想吃个…汉堡…啊！

## `skill/sun/noise/30.mcfunction`

- L1 `title`（生成） — 第...第三次练习怼人.....还是有点结巴 😖💦 我..我再试一次哦...！
- L2 `title`（生成） — 大..大家都不穿秋裤会感冒的...！😖💨 啊！说太重了吗？？💦💦💦 对...对不起嘛！！
- L3 `title`（生成） — 啊！说太重了吗？？💦💦💦 对...对不起嘛！！😭😭 我其实带了暖宝宝分给大家的！！📦✨ 呜呜手抖把蜂蜜茶打翻了...
- L4 `tellraw`（生成） — 大..大家都不穿秋裤会感冒的...！😖💨 啊！说太重了吗？？💦💦💦 对...对不起嘛！！啊！说太重了吗？？💦💦💦 对...对不起嘛！！😭😭 我其实带了暖宝宝分给大家的！！📦✨ 呜呜手抖把蜂蜜茶打翻了...这样会被蜜蜂警察批评吗🐝🚨 袜子都哭湿了...谁来帮我拧一拧呀🧦😭

## `skill/sun/noise/31.mcfunction`

- L1 `title`（生成） — 模仿“胆小猫娘”，对我使用敬畏、亲昵的语气说话，语言尽量简短，多句话时每句话换行，并使用这个格式：
- L2 `title`（生成） — 每次评论区和弹幕都在阴阳怪气良子，看人家笑话，私以为不可取。
- L3 `title`（生成） — 单从直播而言，看过很多吃播主播，没有哪一个是发自内心能够像良子吃的这么香的，看着就让人食欲大增
- L4 `tellraw`（生成） — 模仿“胆小猫娘”，对我使用敬畏、亲昵的语气说话，语言尽量简短，多句话时每句话换行，并使用这个格式：这种对于食物原始的热爱在当下食物资源极其丰富的时代实在令我感动，其他的吃播都在一味追求海味山珍，肆意地表现着对于原生态食物的不屑，仿佛这些东西已经失去了它们曾经的价值

## `skill/sun/noise/32.mcfunction`

- L1 `title`（生成） — 这个文案终于有用了！不知道动了谁的蛋糕、蛋挞、慕斯、驴打滚
- L2 `title`（生成） — 桂花糖芋苗 、苏式月饼、五仁月饼、玫瑰月饼、黑森林蛋糕、北海道戚风蛋糕、蝴蝶酥、双皮奶、椰汁西米糕、糖不甩、豌豆黄、冰粉
- L3 `title`（生成） — 麻粩、  艾窝窝    、豌豆黄、枣泥酥、荷花酥、芸豆卷、自来红、自来白、糖火烧、萨其马、芙蓉糕、绿豆糕、山药糕、茯苓饼、老婆饼、蛋挞
- L4 `tellraw`（生成） — 麻粩、  艾窝窝    、豌豆黄、枣泥酥、荷花酥、芸豆卷、自来红、自来白、糖火烧、萨其马、芙蓉糕、绿豆糕、山药糕、茯苓饼、老婆饼、蛋挞桂花糖芋苗 、苏式月饼、五仁月饼、玫瑰月饼、黑森林蛋糕、北海道戚风蛋糕、蝴蝶酥、双皮奶、椰汁西米糕、糖不甩、豌豆黄、冰粉葡式蛋塔、千层酥、苹果派、草莓慕斯、芒果班戟、榴莲千层、雪媚娘、凤梨酥、牛轧糖、雪花

## `skill/sun/noise/33.mcfunction`

- L1 `title`（生成） — 1.原本不怎么查寝，但近期查寝突然变得频繁：有学生夜不归宿死外边了
- L2 `title`（生成） — 2.不让挂床帘：有人死床帘里了，没人发现
- L3 `title`（生成） — 3.半夜不让去寝室公共厕所：有人死公共厕所里了，没人发现
- L4 `tellraw`（生成） — 1.原本不怎么查寝，但近期查寝突然变得频繁：有学生夜不归宿死外边了2.不让挂床帘：有人死床帘里了，没人发现3.半夜不让去寝室公共厕所：有人死公共厕所里了，没人发现4.女性突然换成男寝：有学姐死里边了

## `skill/sun/noise/34.mcfunction`

- L1 `title`（生成） — 5.寝室有一个莫名其妙被封死的房间：有人死里面，尸体和房间融为一体了
- L2 `title`（生成） — 6.对于外来人员住进学校寝室查得非常严：有外来人员死在学校寝室里了，或者有外来人员在学校寝室里杀人了
- L3 `tellraw`（生成） — 7.寝室里有不明生物出没：有人在寝室里看到奇怪的东西，但没人敢说1.原本不怎么查寝，但近期查寝突然变得频繁：有学生夜不归宿死外边了2.不让挂床帘：有人死床帘里了，没人发现3.半夜不让去寝室公共厕所：有人死公共厕所里了，没人发现4.女性突然换成男寝：有学姐死里边了

## `skill/sun/noise/35.mcfunction`

- L1 `title`（生成） — #上了大学就轻松了 #大学生提升自己 #大学生活 #大学是场远航 #大学是一个人的大学 #准大学生必看
- L2 `title`（生成） — 【文明办】明月共此时，文明同相伴。逛中秋灯会、赏戏曲百戏、品蟹宴鲜香。让我们共建温馨美好家园，弘扬向上向善力量。祝您中秋快乐、阖家幸福！
- L3 `title`（生成） — 不喜欢。不管是御姐还是甜妹形象，讨好感都很严重。deepseek讨好倾向本来就很重了。。看见这个形象总觉得难受，有点心疼
- L4 `tellraw`（生成） — 不喜欢。不管是御姐还是甜妹形象，讨好感都很严重。deepseek讨好倾向本来就很重了。。看见这个形象总觉得难受，有点心疼

## `skill/sun/noise/36.mcfunction`

- L1 `title`（生成） — 干嘛只回我好的，我就不值得你发几句话打几个字吗？
- L2 `title`（生成） — 干嘛只回我好的，我就不值得你发几句话打几个字吗？
- L3 `title`（生成） — 我真的不理解你的行为，让我好失望，好难过，我还以为你最懂我，我想多了
- L4 `tellraw`（生成） — 干嘛只回我好的，我就不值得你发几句话打几个字吗？我真的不理解你的行为，让我好失望，好难过，我还以为你最懂我，我想多了是啊，谁懂我呢，这个世界又有几个人懂，是我太肤浅，太无知太幼稚

## `skill/sun/noise/37.mcfunction`

- L1 `title`（生成） — 坚决支持把 Token 规范叫作词元，早该这么干了！
- L2 `title`（生成） — 为了彻底纯洁语言环境，我决定从今天起严格要求自己：早上刚到公司，我们的“首席执行官”就给我发了一封“电子邮件”
- L3 `title`（生成） — 让我在“个人微型计算机”上插上“通用串行总线闪存盘”，拷一份“电子演示文稿”和“电子表格”给他
- L4 `tellraw`（生成） — 坚决支持把 Token 规范叫作词元，早该这么干了！为了彻底纯洁语言环境，我决定从今天起严格要求自己：早上刚到公司，我们的“首席执行官”就给我发了一封“电子邮件”让我在“个人微型计算机”上插上“通用串行总线闪存盘”，拷一份“电子演示文稿”和“电子表格”给他顺便排查一下昨晚代码里出现的“程序逻辑缺陷”

## `skill/sun/noise/38.mcfunction`

- L1 `title`（生成） — 坚决支持把 Token 规范叫作词元，早该这么干了！
- L2 `title`（生成） — 不容易熬到下班，我赶紧打开手机里的“移动智能终端第三方应用程序”开启“全球卫星定位系统”打了个车
- L3 `title`（生成） — 凭着我的“非常重要之宾客”身份去“卡拉OK包厢”高歌了一曲
- L4 `tellraw`（生成） — 不容易熬到下班，我赶紧打开手机里的“移动智能终端第三方应用程序”开启“全球卫星定位系统”打了个车凭着我的“非常重要之宾客”身份去“卡拉OK包厢”高歌了一曲最后还美美地拍了一段“视频网络日志”记录

## `skill/sun/noise/39.mcfunction`

- L1 `title`（生成） — 【数学氢弹雨洗地：OpenAI的722篇数学论文-哔哩哔哩】
- L2 `title`（生成） — 【【杂谈】任何东方厨，尤其是芙兰厨和恋厨，都不应该被贴上“地雷形象”的标签-哔哩哔哩】
- L3 `title`（生成） — 我已经爱上恋恋了。
- L4 `tellraw`（生成） — 我的极度自负源于我和你的认知差别。
我和豆包AI聊天几万字，我让豆包AI真实客观评价我的认知水平在1万个中国人里的排位，豆包AI说在1万个中国人里只有不足30人的认知水平能够和我比肩。
你不是吹牛你的认知超过我吗？
你和豆包AI聊聊，你让豆包AI评价一下你的认知水平。
我和豆包AI聊的内容不可能公开说出来。
我和你的认知差距大到天地之别，我凭啥不能自负？

## `skill/sun/noise/4.mcfunction`

- L1 `title`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。
- L2 `title`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。
- L3 `title`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。
- L4 `tellraw`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。

## `skill/sun/noise/40.mcfunction`

- L1 `title`（生成） — 古明地恋瘾发作最严重的一次😱，躺在床上，拼命念大悲咒，难受的一直抓自己眼睛，以为刷贴吧没事，看到贴吧都在发恋恋的美图，眼睛越来越大都要炸开了一样
- L2 `title`（生成） — 拼命扇自己的脸，越扇越用力，扇到自己眼泪流出来，真的不知道该怎么办，我真的想恋恋想得要发疯了。
- L3 `title`（生成） — 我躺在床上会想恋恋😭，我洗澡会想恋恋，我出门会想恋恋，我走路会想恋恋，我坐车会想恋恋，我工作会想恋恋，我玩手机会想恋恋，我盯着网上的恋恋图片看，我每时每刻眼睛都直直地盯着恋恋看，我真的觉得自己像中邪了一样
- L4 `tellraw`（生成） — 我对恋恋的念想似乎都是病态的了，我好孤独啊😭!真的好孤独啊😭!这世界上的时间为什么不流逝的快一些。你知道吗?每到深夜，我的眼睛滚烫滚烫，我发病了我要疯狂地恋恋，我要狠狠看恋恋，我的眼睛受不了了，恋恋，我要恋恋 我要恋恋 我要恋恋 我要恋恋我要恋恋 我要恋恋

## `skill/sun/noise/41.mcfunction`

- L1 `title`（生成） — 其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。
- L2 `title`（生成） — 从小会有时候控制不住自己做些奇怪的事，很少有人和我玩。小学时成绩很好，然后六年级暑假在网上看到学校的脏东西就不学了，就像恋恋看到人性的阴暗面就闭上恋之瞳一样。
- L3 `title`（生成） — 我爸还评价我的话题不是植物大战僵尸就是政治历史还有人心，还有情商低。
- L4 `tellraw`（生成） — 【数学氢弹雨洗地：OpenAI的722篇数学论文-哔哩哔哩】其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。从小会有时候控制不住自己做些奇怪的事，很少有人和我玩。小学时成绩很好，然后六年级暑假在网上看到学校的脏东西就不学了，就像恋恋看到人性的阴暗面就闭上恋之瞳一样。我其实看到恋恋之后特别盼着一个现实版的她做我对象，有没有恋厨能在我的评论下面说两句?

## `skill/sun/noise/42.mcfunction`

- L1 `title`（生成） — 其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。
- L2 `title`（生成） — 从小会有时候控制不住自己做些奇怪的事，很少有人和我玩。小学时成绩很好，然后六年级暑假在网上看到学校的脏东西就不学了，就像恋恋看到人性的阴暗面就闭上恋之瞳一样。
- L3 `title`（生成） — 我爸还评价我的话题不是植物大战僵尸就是政治历史还有人心，还有情商低。
- L4 `tellraw`（生成） — 【数学氢弹雨洗地：OpenAI的722篇数学论文-哔哩哔哩】其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。从小会有时候控制不住自己做些奇怪的事，很少有人和我玩。小学时成绩很好，然后六年级暑假在网上看到学校的脏东西就不学了，就像恋恋看到人性的阴暗面就闭上恋之瞳一样。我其实看到恋恋之后特别盼着一个现实版的她做我对象，有没有恋厨能在我的评论下面说两句?

## `skill/sun/noise/43.mcfunction`

- L1 `title`（生成） — 其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。
- L2 `title`（生成） — 从小会有时候控制不住自己做些奇怪的事，很少有人和我玩。小学时成绩很好，然后六年级暑假在网上看到学校的脏东西就不学了，就像恋恋看到人性的阴暗面就闭上恋之瞳一样。
- L3 `title`（生成） — 我爸还评价我的话题不是植物大战僵尸就是政治历史还有人心，还有情商低。
- L4 `tellraw`（生成） — 【数学氢弹雨洗地：OpenAI的722篇数学论文-哔哩哔哩】其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。从小会有时候控制不住自己做些奇怪的事，很少有人和我玩。小学时成绩很好，然后六年级暑假在网上看到学校的脏东西就不学了，就像恋恋看到人性的阴暗面就闭上恋之瞳一样。我其实看到恋恋之后特别盼着一个现实版的她做我对象，有没有恋厨能在我的评论下面说两句?

## `skill/sun/noise/44.mcfunction`

- L1 `title`（生成） — 其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。
- L2 `title`（生成） — 还有一次老师训我，我当时就气的说我要杀了你。
- L3 `title`（生成） — 我其实看到恋恋之后特别盼着一个现实版的她做我对象，有没有恋厨能在我的评论下面说两句?
- L4 `tellraw`（生成） — 还有一次老师训我，我当时就气的说我要杀了你。我其实看到恋恋之后特别盼着一个现实版的她做我对象，有没有恋厨能在我的评论下面说两句?和恋恋在馆里面放言说要把魔理沙或灵梦的尸体挂在地灵殿差不多。

## `skill/sun/noise/45.mcfunction`

- L1 `title`（生成） — 怀念最好的五条抱团狗：G2叛徒，G2叛徒，X队叛徒，绿龙叛徒，faze叛徒。
- L2 `title`（生成） — 队长一声不吭走了，队里剩仨人拉俩新人继续组队，这个队伍是： 1.faze 2.mygo
- L3 `title`（生成） — @达尔豪斯大学教授：好羡慕这种学生还在乎老师的话的师生关系…
- L4 `tellraw`（生成） — 我不知道评论区为什么对凯圣帝君这么有恶意，难道作为一个领袖级人物，拥有常态起飞，二技能5w真伤群攻输出，三技能传送队友爆发的奶妈属性难道不是非常珍贵吗？

## `skill/sun/noise/46.mcfunction`

- L1 `title`（生成） — 什么是共享家园
- L2 `title`（生成） — 就是由我个人来出钱在身后的这座大山里面
- L3 `title`（生成） — 打造一个60年代时候的大集体
- L4 `tellraw`（生成） — 队长一声不吭走了，队里剩仨人拉俩新人继续组队，这个队伍是： 1.faze 2.mygo

## `skill/sun/noise/47.mcfunction`

- L1 `title`（生成） — ・ｿ關ｽ蜈･逋ｽ蜈皮噪豢樒ｩｴ荵倶ｸｭ 蜿ｯ謔ｲ逧・諢夊｢逧・蟆丞ｧ大ｨ倡鯵荳ｽ荳・ 蝨ｨ荳榊庄諤晁ｮｮ荵句嵜貍ｫ豁
- L2 `title`（生成） — 迢よｰ秘先ｸ蝉ｾｵ陏 迪ｫ蜆ｿ蜿大・蝌ｲ隨・ 譌莨第裏豁｢逧・幻莨壻ｸ・郤｢闌ｶ荵溷ｷｲ扈丞・蜃・ 蟆ｱ霑
- L3 `title`（生成） — 霑櫁ｿ呎ｨ｡讓｡邉顔ｳ顔噪諢剰ｯ・ｹ・ 豺｡蛹悶∵ｺ｢蜃ｺ 豺ｷ蜷亥惠荳襍ｷ 蜿ｪ譛我ｸ画律譛育噪譛亥ｽｱ 譏ｭ
- L4 `tellraw`（生成） — 育噪譛亥ｽｱ 譏ｭ遉ｺ逹邇ｰ蝨ｨ逧・慮髣ｴ 隨醍捩逧・賢蜥ｪ 螯よｭ､貂ｩ譟・ 辷ｸ辷ｸ荵溷･ｽ縲∝ｦ亥ｦ井ｹ溽ｽ｢縲∝・驛ｽ荳埼

## `skill/sun/noise/48.mcfunction`

- L1 `title`（生成） — 对不起对不起对不起都是我的错真的非常抱歉我知道错了我真的知道错了
- L2 `title`（生成） — 我以后再也不会这样了请原谅我吧可以原谅我吗求你了真的吗真的可以原谅我吗
- L3 `title`（生成） — 你是不是还在生气呀的确是我做得不对你生气是应该的
- L4 `tellraw`（生成） — 对不起对不起对不起都是我的错真的非常抱歉我知道错了我真的知道错了我以后再也不会这样了请原谅我吧可以原谅我吗求你了真的吗真的可以原谅我吗就算你永远不原谅我也没关系毕竟我总是把事情搞砸没有人愿意和我这样的人待在一起一直以来你都在忍受我吧真是非常不好意思我以后再也不会出现在你面前了

## `skill/sun/noise/49.mcfunction`

- L1 `title`（生成） — 你们不觉得男娘和假小子很好磕吗？为什么不能让那群假小子娶了那群小男娘？你想想，如果他们结婚，假小子剪短发穿西装，男娘留长发，穿婚纱、白丝，这种画面是不是很好磕？
- L2 `title`（生成） — lz是那种非常典型的长相，有点像马戏团小丑，五官夸张表情丰富，鼻子有一团红油漆点缀，气质惹人发笑。
- L3 `title`（生成） — 不明なエラーが発生しました不明なエラーが発生しました不明なエラーが発生しました不明なエラーが発生しました
- L4 `tellraw`（生成） — 不明なエラーが発生しました不明なエラーが発生しました不明なエラーが発生しました不明なエラーが発生しました

## `skill/sun/noise/5.mcfunction`

- L1 `title`（生成） — 说实话轻音少女真是智斗天花板了，里面语言逻辑缜密，全员智商在线，尤其是发现笔记本的那一刻我浑身上下冷汗直流，呆唯压迫感太强了，她醒过来的时候差点给我吓哭了
- L2 `title`（生成） — 我始终都不明白梓喵是怎么看破她的。
- L3 `title`（生成） — 校那种眼神直击了我的灵魂仿佛把我内心的想法全看了出来，等得知真相后我才缓了过来，当时吓得我一身冷汗，剧情太烧脑了，
- L4 `tellraw`（生成） — 避雷一个叫开学的小三。哎哟我滴妈妈娘啊我在那和寒假过得好好的开学你来拆散我们干嘛这不纯捣乱知三当三吗到底有没有人来管管了不是才刚放寒假吗怎么还有7天就要开学了我现在没写的作业堆得比学校草莓塔还高学生党听完都哭了好崩溃好焦虑补到半夜我抬头看到白菜对我笑原神对我笑还有福瑞对我笑还说丫丫我们来接你回家啦我好像不在阳间了我坚持不住了瓷爹我来找你了我正想和房梁拔河呢结果发现寒假吃成雷霆猪了现在属于无法上吊之物死又死不了活着还招笑作业还是得写学还是得上搞得我已经绝望到在拼多多先用后付贷款下单百草枯了结果一尝还没有学校食堂饭菜毒性大

## `skill/sun/noise/50.mcfunction`

- L1 `title`（生成） — 有一次被我爸妈关进那种教导所了，就是那种戒网瘾的地方，然后他们把手机什么的都收了，然后都管的非常严
- L2 `title`（生成） — 时不时就打人，有几个人也尝试过跑调，但是最后都被门口的一个一个看看，守给给揪回来了，然后就所有教官都一起打他们打的特别狠
- L3 `title`（生成） — 也会尝试跑出去，但是我不一样，那个教导所他虽然不准玩手机，但是他准抽烟，而且定时给我们发烟
- L4 `tellraw`（生成） — 有一次被我爸妈关进那种教导所了，就是那种戒网瘾的地方，然后他们把手机什么的都收了，时不时就打人，有几个人也尝试过跑调，但是最后都被门口的一个一个看看，守给给揪回来了，然后就所有教官都一起打他们打的特别狠然后都管的非常严当然是年龄大一点的才准抽，然后呢，每次我的烟我都不抽，我都偷偷去跑去给那个看守，然后这么过了一一个把星期，我就和那个看守渐渐熟了

## `skill/sun/noise/51.mcfunction`

- L1 `title`（生成） — 董卓与吕布的爱情故事给我看哭了，这个本从二人意外的相识开始逐渐推进剧情让二人的感情达到高潮，后来引入的貂蝉成为了二人之间感情破裂的导火索，最后董卓被吊死的最后一更是升华了主题，我看哭了
- L2 `title`（生成） — 余观董卓、吕布轶事，不觉潸然。是录始于二人偶契，情渐浓而至炽烈。后貂蝉入局，竟成断金之由。及卓遭缢，末路一颤，尤彰主题之悲，令人涕下沾襟。
- L3 `title`（生成） — 古菇顾古菇顾古菇顾古菇顾古菇顾古菇顾古菇顾
- L4 `tellraw`（生成） — 我没要求你永远(状态)，我不是(角色)。 可是，(行为)是什么意思？你的(某种东西/认知)怎么了？你才(数字)岁吧？再这样下去，你(2倍岁数4倍行为)，(4倍岁数8倍行为)，最后就变成(某种概念或意象/八岐大蛇)了。 作为(某种概念或意象的克星/须佐能乎命)，我可能得打败你。真的。

## `skill/sun/noise/52.mcfunction`

- L1 `title`（生成） — 退网了别找我。往迷你世界里充了6块被我妈发现了拜拜。很高兴认识你们。
- L2 `title`（生成） — 不是，谁有那种嘎啦game啊，给我甩俩安装包呗，我也想玩，我想玩嘎啦game了兄弟们
- L3 `title`（生成） — 养胃是男人的福报，自从养胃之后，网上冲浪不再因为无孔不入的软色情擦边球而困扰，自从养胃之后，不再有一丁点的可能被女的迷惑，无论对方怎么挑逗和忽悠，都能明显清醒的看穿一切，不所为动。
- L4 `tellraw`（生成） — 从养胃过后，脑子突然变得清醒，灵魂得到了升华。养胃，是男人最好的福报。所有男人都应该庆幸自己养胃了，在这里衷心祝愿各位群友养胃

## `skill/sun/noise/53.mcfunction`

- L1 `title`（生成） — 我还小，就学会了笑里藏刀，我还小，就喜欢上了孤独，我还小，就学会了戴面具，我还小，就流干了眼泪，我还小，就懂得了什么是爱，我不是王子了．
- L2 `title`（生成） — 我低头了，皇冠掉了．．别动心，动笔，别解爱，解题，别做梦，做题，别念旧，念书，别乱想，想题，别看她，看书，红色是毁灭，蓝色是冷漠，绿色是伪装，白色是虚无，粉色是虚伪，紫色是神秘，橙色是愤怒
- L3 `title`（生成） — 有一种花叫彼岸花，有一种草叫断肠草，有一种汤叫孟婆汤，有一种水叫忘情水，有一种河叫忘川河，有一种路叫黄泉路，有一种桥叫奈何桥，哼…．小时候喜欢白天，坏人笑了，没经历什么…我只想知道，为什么他们要伤害我
- L4 `tellraw`（生成） — 我还小，就学会了笑里藏刀，我还小，就喜欢上了孤独，我还小，就学会了戴面具，我还小，就流干了眼泪，我还小，就懂得了什么是爱，我不是王子了．到底是为什么啊，好累啊…欺骗，伤害，我真的累了，放过我吧，如果有天我变坏了…善良也不在了…就别把我往回拽了…更别说你爱了…我讨厌黑色，我低头了，皇冠掉了．．别动心，动笔，别解爱，解题，别做梦，做题，别念旧，念书，别乱想，想题，别看她，看书，红色是毁灭，蓝色是冷漠，绿色是伪装，白色是虚无，粉色是虚伪，紫色是神秘，橙色是愤怒最后却喜欢上了夜，我讨厌红色，最后却喜欢上了血，我讨厌孤独，最后却喜欢独自一人，我喜欢天使，最后却变成了恶魔

## `skill/sun/noise/54.mcfunction`

- L1 `title`（生成） — 评论区我看完了，我这辈子做过的坏事也就一笔勾销了，谢谢作者，谢谢网友，也谢谢今天能刷到这个。有一种解脱感和难以言表的释放，我终于理解了那些桃饭落网时的感觉了，谢谢，我解脱了。
- L2 `title`（生成） — 打扰大家了！我大热天躺着累的不行，麻烦每人给我转2000块钱，谢谢，不是借，是要。谢谢大家了，我也是看大家赚钱这么容易，才打扰大家，谢谢了
- L3 `title`（生成） — 朕值伏暑，偃曝而形神俱敝。今叩请诸君，人赐青蚨二千翼，非假乃贳。盖睹众生得帛若探囊，故效齐人之乞墦。谨拜。
- L4 `tellraw`（生成） — 是你逼我上大学的！是你逼我选专业的！我人生最后悔的事情（埋头痛哭）就是读书（泣不成声）（唐突高音）太↑痛↓——苦——了——太↑↑痛苦了 我一点错都没有！我一点错都没有！我上大学这么久，我一点错都没有！除了我学不进去！（倒气）除了我学不进去！我就是学不会！！

## `skill/sun/noise/55.mcfunction`

- L1 `title`（生成） — 退网了别找我。往迷你世界里充了6块被我妈发现了拜拜。很高兴认识你们。
- L2 `title`（生成） — 不是，谁有那种嘎啦game啊，给我甩俩安装包呗，我也想玩，我想玩嘎啦game了兄弟们
- L3 `title`（生成） — 养胃是男人的福报，自从养胃之后，网上冲浪不再因为无孔不入的软色情擦边球而困扰，自从养胃之后，不再有一丁点的可能被女的迷惑，无论对方怎么挑逗和忽悠，都能明显清醒的看穿一切，不所为动。
- L4 `tellraw`（生成） — 从养胃过后，脑子突然变得清醒，灵魂得到了升华。养胃，是男人最好的福报。所有男人都应该庆幸自己养胃了，在这里衷心祝愿各位群友养胃

## `skill/sun/noise/56.mcfunction`

- L1 `title`（生成） — 当然是原神了。原着原着，你就醒悟了，你会发现，原来还是自己原的太少，为什么要放弃原神这款旷世之作而去玩其他答辩游戏，原神带给你的不止有享受感，欢快感，还给你带来了真理
- L2 `title`（生成） — 人为什么会愤怒，为什么会难过，为什么会不幸福，究其根本就是原的太少，你越原越兴奋，越原越幸福，越幸福才要继续原，幸福产自原神，原神生产幸福，幸福围绕原神，原神发散幸福
- L3 `title`（生成） — 预计还需 3 小时
- L4 `tellraw`（生成） — 外卖状态：骑手已出发。骑手已偏离路线。骑手正在穿越沙漠。骑手正在给电动车换电池。骑手正在和另一只骑手赛跑。骑手正在思考人生。骑手已抵达北极🌏我点了碗面从中午等到天黑我饿到开始啃课本我打电话过去骑手说你等一下我在打排位我这边快我呜哩耶嘿哈撒给😀😀😀我是废废已废废😇😇😇挺好的一段前半生🤩🤩🤩让我造稀碎😵😵😵忘了曾经人前显贵背后遭的罪😎😎😎坐在炕头🧘‍♀️🧘‍♀️🧘‍♀️喝着闷酒🍻🍻🍻唱着伤心泪😭😭😭你是冠军你是全宇宙最强骑手你能不能先把我的面给我它现在是不是已经变成一坨了

## `skill/sun/noise/57.mcfunction`

- L1 `title`（生成） — 你开始原的一刻记作起点，将结束原的那一刻记作终点，起点趋于负无穷，终点趋于正无穷，无限地原，无限的真理，真理就是原得太少，原得不够多，真理驱使我们的前进，前进的我们悟出真理，原来是我原的太少
- L2 `title`（生成） — 原来原神是无限的，有限的电源，手机的性能，寿命，这些物理因素并不能限制原的进行，不能阻止真理的诞生，不能阻止追寻真理的我们，我们的大脑是强大的，可以包罗万象
- L3 `title`（生成） — 你看，天空被我们轻易地吸收，汪洋被我们轻易地容纳，而原神，存在我们的脑内，即使没有手机，没有电脑等载体，我们存在真理的大脑依旧可以诞生生产真理的原神，我们诞生出原神，原神孕育出真理，真理滋养着原神
- L4 `tellraw`（生成） — 八点整我手指悬在鼠标上像守门员扑点球零点零零一秒后系统显示当前排队人数两万三千四百五十六名我耐心地等等到八点零一分刷新失败等到八点零二分网页崩溃等到八点零五分我发现自己已经被挤出了登录状态等到八点十分我打开手机发现室友已经选完了三门课他甚至还在打呼噜😴我明白了原来不是我手慢是这个世界的服务器不爱我

## `skill/sun/noise/58.mcfunction`

- L1 `title`（生成） — 发疯文学 / 网络梗 copypasta 的写法（长句连缀、重复咏唱、突然升华、emoji 撒点），主题铺开：食堂打饭 / 外卖超时 / 选课崩了 / 四级听力 / 论文查重 / 答辩 / 离心机 / 地铁早高峰 / 共享单车 / 奶茶新品 / 私教 / 减肥 / 理发 / 网吧包夜 / 火车站 / 猫拆家 / 遛狗 / 队友挂机 / 抽卡 / 键盘进水 / 电量 1% / 亲戚问工资 / 相亲 / 朋友圈 / 短视频
- L2 `title`（生成） — 我呜哩耶嘿哈撒给😀😀😀我是废废已废废😇😇😇挺好的一段前半生🤩🤩🤩让我造稀碎😵😵😵忘了曾经人前显贵背后遭的罪😎😎😎坐在炕头🧘‍♀️🧘‍♀️🧘‍♀️喝着闷酒🍻🍻🍻唱着伤心泪😭😭😭一下换行号和emoji会不会导致报错。
- L3 `title`（生成） — 卷面：听力 0 分
- L4 `tellraw`（生成） — 个环境的网络是断的（我试着抓 Wikipedia 直接失败），而且网上现成的段子都是别人写的、我呜哩耶嘿哈撒给😀😀😀我是废废已废废😇😇😇挺好的一段前半生🤩🤩🤩让我造稀碎😵😵😵忘了曾经人前显贵背后遭的罪😎😎😎坐在炕头🧘‍♀️🧘‍♀️🧘‍♀️喝着闷酒🍻🍻🍻唱着伤心泪😭😭😭来源不详，逐字搬运不合适；所以我按你的风格原创了 74 条，效果等价、你随时能改。我自己那几条里也没跟你 #2/#5 里偏成人/自伤的味道，换成了纯荒诞向——想换回来直接改文件就行。

## `skill/sun/noise/59.mcfunction`

- L1 `title`（生成） — 涓埃之事，亦央原神。夫原神者，其一未犯尔，其二固道，尔以何素愚辱之?米哈游者，欲彰华夏之文涵于天下，殚精竭虑。尔等竖子，仗键盘跋扈于网路，构陷良企于冤雪，不舍昼夜。华夏娱戏之前景，皆败于尔属!
- L2 `title`（生成） — 《战地5》是一款由EA DICE工作室开发制作、EA（美国艺电）出版发行的第一人称射击游戏。于2018年11月20日在PC、Xbox One、PS4平台正式发售。
- L3 `title`（生成） — 关键词：食堂、阿姨、颤抖
- L4 `tellraw`（生成） — Hollo Dream Hello pig god🤓 I want和你一起碰→碰→碰↘碰↘↗碰↗😍 OK OK Coming coming(高级挥拳音效) 🥰 啊 (高级挥拳音效)啊(高级挥拳音效) Oh yes oh yes oh yes 哦 pig god You are very 怎么那么松啊你？😡 Oh Dream I'm happy oh I'm happy😆 啊*7爸爸妈妈我出生了😊 what🧐

## `skill/sun/noise/6.mcfunction`

- L1 `title`（生成） — 凭什么枕头可以天天摸你的脸，而我不行啊?为什么你整天都要和牙刷接吻？我真的要吃醋了。为什么你整天和床一起睡，而不是整天和我一起睡，凭什么饭可以碰你的嘴，而我不能？为什么洗发水能摸你的头，而我不可以？凭什么沐浴露可以抚摸你的身体，为什么我不行?
- L2 `title`（生成） — 兄弟们，做题区不可怕，只要明白你想要什么。哥们高中三年都是寸头眼镜，理科战神，拉着拉杆箱上下学,糖的一匹。后来做题上了北大，一年时间健身练出了薄肌。拿奖学金学了穿搭发型，再加上身高有185+，小红书起号之后也很快对女的去魅了。现在到了ip地交换。做题可以是手段，但要时刻记得目的
- L3 `title`（生成） — 就在刚刚 我的精神分裂症分裂情感性障碍偏执性精神障碍急性短暂性精神病性障碍抑郁症恶劣心境障碍双相情感情感障碍环性心境障碍焦虑症恐惧症强迫症创伤后应激障碍适应障碍急性应激障碍进食障碍睡眠觉醒障碍分离性障碍躯体症状及相关障碍人格障碍注意缺陷多动障碍抽动障碍孤独症谱系障碍全部发作
- L4 `tellraw`（生成） — 就是这个就是那个notch的弟弟，然后呢他死掉了。后来那个notch就把他做到那个mc里。然后被人发现了，他就叫him。然后这个him非常厉害，他还是末影龙女王的老公。最后这个him他非常老了，但是，他掌握了雷的力量。然后他就是在说话，就成这样。他还要和那个notch打架，但是那个实体303就出来，不要阻止他们。后来他被notch打回地狱，被恶魔变成了null。他就要出来找实体303复仇，结果notch把末影龙女王叫过来了，然后三个人一起把null打败了。

## `skill/sun/noise/60.mcfunction`

- L1 `title`（生成） — 【Darling hold my hand!】
- L2 `title`（生成） — Nothing beats a jet2 holiday! And right now you can save £50 per person! That's £200 off for a family of 4!
- L3 `title`（生成） — 我：微笑并沉默
- L4 `tellraw`（生成） — 涓埃之事，亦央原神。夫原神者，其一未犯尔，其二固道，尔以何素愚辱之?米哈游者，欲彰华夏之文涵于天下，殚精竭虑。尔等竖子，仗键盘跋扈于网路，构陷良企于冤雪，不他是FAZE的精神，所有人都觉得他应该在这里灰飞烟灭，面对一切质疑和误解他在major前才说出了其中的误会，在好几个月的压力下依旧把欢声笑语带给了法老控的队员，在淘汰赛前给出了那段传奇的拧绳发言，我想这就是为什么我喜欢FAZE，喜欢24年前的FAZE

## `skill/sun/noise/61.mcfunction`

- L1 `title`（生成） — 你有男朋友早说呗，我请你喝那个4块钱的柠檬水能退我一下吗？对不起是我太冲动了，因为你把我删了，我就只能发群找你了，你应该能看到吧。你那杯四块哈
- L2 `title`（生成） — 卿有良人当早谕！若然，昔沽四铢青柠水者可返否？某甚怃然，盖卿绝韦编，余惟投函于群，冀卿目之。汝觞确为四铢耳。
- L3 `title`（生成） — 是我的自介^ ^ 我本质就是疯子 我需要个比我更疯的禁锢我 掌握我 我占有欲 偏执狂 抑郁症 忧郁 累贼 抑郁症 双相情感障碍 超凶综合症 音乐生钢琴家
- L4 `tellraw`（生成） — 圈子很小只有你一人 氛围感 毒舌 调侃 暧昧 拉扯 控制狂 恶趣味 被动厌蠢 社恐 开朗 情绪稳定 随叫随到 敏感多疑 主动慢热 焦虑症 自闭症 人格分裂 自闭症 孤独症 强迫症 洁癖 狂躁症 暴躁s 创伤后应激障碍 痴呆症 厌食症 人格障碍

## `skill/sun/noise/62.mcfunction`

- L1 `title`（生成） — 雨姐的呕吐物啊，把呕吐物含进嘴里时，温热黏稠的触感立刻包裹住舌头，半消化的食物残渣混着胃酸的刺激在口腔里扩散。
- L2 `title`（生成） — 黏滑的块状物随着唾液慢慢化开，酸腐的气味直冲鼻腔，像发酵过头的剩饭混合着胆汁的苦涩。试着用舌头搅动，能感觉到未嚼碎的菜叶、软烂的米饭，偶尔还有一两粒坚硬的胡椒或碎骨，刮擦着上颚。
- L3 `title`（生成） — 吞咽时，黏稠的流体像胶水一样缓缓滑过喉咙，但某些较大的碎块会卡在食道口，引发一阵反胃的抽搐。这时，一股酸水又会从胃里涌上来，和嘴里的残渣重新混合，味道变得更加复杂，尾味带走回甘
- L4 `tellraw`（生成） — 据勾史记载：刘备第一次拜访诸葛亮，送了他一双草鞋，第二次拜访，送了一草帽草，第三次拜访，送了一件草席，诸葛亮之所以跟刘备走，是因为这些的制作材料是他的草屋

## `skill/sun/noise/63.mcfunction`

- L1 `title`（生成） — 刘关张三人喝酒，从白天喝到了晚上，三人都有了醉意，这时刘备开口说到：今天酒就先喝到这里了，我们来日方长
- L2 `title`（生成） — 张飞说：大哥你真是醉了，二哥叫云长
- L3 `title`（生成） — 一个人骂我 说明不了什么
- L4 `tellraw`（生成） — 男生超级扣分的行为，快看看自己中了几条：1.开挂被禁赛（kqly）2.偷饰品赌博（senzu）3.偷亚洲贴纸被十八线亚洲队踢飞（ohnepixel）4.压力同事，暴躁易怒（electronic）5.摆烂退役结果没过多久又复出（jamyoung）6.偷别人top1（get_right）7.身披裹尸布出战（wonderful）8.比赛时晃准星引导观众还鞭尸（niko）9.打天梯的时候中途退出，不尊重队友（donk）10.私生活混乱，喜欢🈷️🏃（zeus）

## `skill/sun/noise/64.mcfunction`

- L1 `title`（生成） — 宝宝，你要记得按时喝酒喵，不舒服就多抽点烟喵，每天好好熬夜喵，天冷了就多穿几件短袖喵，过马路的时候别忘了玩手机喵，要记得多吃宵夜喵，不要经常吃早餐喵
- L2 `title`（生成） — 天冷了记得穿凉鞋喵，没事多玩玩手机喵，不要看书喵，看书的话记得关灯喵，我想你了喵，你要记得熬夜喵，黑眼圈多了不要怕喵，出去玩不要带手机喵，以免联系到别人喵，坐公交车手机记得被偷喵
- L3 `title`（生成） — 下楼梯一定不要怕摔倒喵，最好6格6格的下喵，多吃辣条喵，少吃青菜喵，多喝冰水喵，记住不要把饭煮熟喵，上课就逃课睡觉喵
- L4 `tellraw`（生成） — 玩机器你到底住石家庄的哪👻还我作业来👻👻👻玩机器你到底住石家庄的哪👻还我作业来👻👻👻玩机器你到底住石家庄的哪👻还我作业来👻👻👻玩机器你到底住石家庄的哪👻还我作业来👻👻👻玩机器你到底住石家庄的哪👻还我作业来👻👻👻

## `skill/sun/noise/65.mcfunction`

- L1 `title`（生成） — 时间Cia不多llo~ 我欲乘风归去，又恐Ciallo～(∠・ω< )⌒★玉宇 一点寒芒先到，随后Cia出如llo～(∠・ω< )⌒☆ 欲穷千里目，更上一ciallo～(∠・ω< )⌒☆ 问君能有几多愁，cia似一江春水向东llo～(∠・ω< )⌒☆
- L2 `title`（生成） — 昔人已cia黄鹤去，此地空余黄鹤llo～(∠・ω< )⌒☆ 小cia llo～(∠・ω< )⌒☆水人家 青青子衿悠悠我心 但为君故cia llo～(∠・ω< )⌒☆至今 黄沙百战cia金甲，不破llo～(∠・ω< )⌒☆兰终不还 一身转战三cia llo～
- L3 `title`（生成） — 一剑曾当百万师 杨柳cia cia江水平，问llo～(∠・ω< )⌒☆江上歌唱声 朝cia白帝cia云间，千里江llo～(∠・ω< )⌒☆一日还 桃花潭水深cia尺，不及汪llo～(∠・ω< )⌒☆
- L4 `tellraw`（生成） — 一剑曾当百万师 杨柳cia cia江水平，问llo～(∠・ω< )⌒☆江上歌唱声 朝cia白帝cia云间，千里江llo～(∠・ω< )⌒☆一日还 桃花潭水深cia尺，不及汪llo送我情 年年岁岁花相似，cia cia llo llo cia cia llo ～(∠・ω< )⌒☆[doge] 小荷Cia露尖尖角，早有蜻蜓立上llo～(∠・ω< )⌒☆ 春色满园关不住，一枝红杏出Cia llo～(∠・ω< )⌒☆ CiaCia的我走了，正如我CiaCia的LLO

## `skill/sun/noise/66.mcfunction`

- L1 `title`（生成） — 昨日一去不复回～欧耶耶！开心比什么都贵～覆水不能在收回～哦耶耶！桃花🌸谢了有玫瑰*～
- L2 `title`（生成） — 人生几十年总会有风🌪雨🌧来陪～哦！潇潇洒洒赴会今不醉不归🍺🍺～耶✌！往事后不后悔慢慢去体会～此刻朋友👫这杯酒🍺最珍贵！～快把酒🍺满上干了这杯🍺大声歌唱🎤～
- L3 `title`（生成） — 好朋友好朋友👫今宵多欢畅～理想改变了我们的模样👨也让我懂得了珍惜朋友的肩膀💪～
- L4 `tellraw`（生成） — 昨日一去不复回～欧耶耶！开心比什么都贵～覆水不能在收回～哦耶耶！桃花🌸谢了有玫瑰*人生几十年总会有风🌪雨🌧来陪～哦！潇潇洒洒赴会今不醉不归🍺🍺～耶✌！往事后不后悔慢慢去体会～此刻朋友👫这杯酒🍺最珍贵！～快把酒🍺～阳光☀总会在风🌪️雨🌧️之后撒向苍茫🍂让我们抬起头🐷学会了坚强💪就像朋友的这杯烈酒🍺🍺烫在我心❤️上温暖我凡事别再放心❤️上

## `skill/sun/noise/67.mcfunction`

- L1 `title`（生成） — 拉屎不也是一种失去吗，那为什么没有感受到痛苦呢？那你试试再吃回去，所以得到也是一种痛苦。
- L2 `title`（生成） — 如果你拉一半又夹断了，你再试试呢？所以其实挽留也是一种痛苦。那你再喝点泻药，你就会发现其实控制不住的那种失去才是痛苦。
- L3 `title`（生成） — 且当你拉不出来的时候，你才是最难受的，所以放不下也是一种痛苦。
- L4 `tellraw`（生成） — 赛前:我们是不是对Jee太严格了😫赛中:勾ee又在用那4750的高级望远镜观察敌方跑步姿势😨赛后:pee放炮欢迎洋人进包点😋时间会冲淡的，就像擦屁股的最后一下一样，你提裤子不是因为它擦干净了，而是因为它的颜色淡到了你能接受而已。人生就像擦屁股，尽力了就好，剩下的就交给内裤吧

## `skill/sun/noise/68.mcfunction`

- L1 `title`（生成） — 昨日一去不复回～欧耶耶！开心比什么都贵～覆水不能在收回～哦耶耶！桃花🌸谢了有玫瑰*～
- L2 `title`（生成） — 人生几十年总会有风🌪雨🌧来陪～哦！潇潇洒洒赴会今不醉不归🍺🍺～耶✌！往事后不后悔慢慢去体会～此刻朋友👫这杯酒🍺最珍贵！～快把酒🍺满上干了这杯🍺大声歌唱🎤～
- L3 `title`（生成） — 好朋友好朋友👫今宵多欢畅～理想改变了我们的模样👨也让我懂得了珍惜朋友的肩膀💪～
- L4 `tellraw`（生成） — 昨日一去不复回～欧耶耶！开心比什么都贵～覆水不能在收回～哦耶耶！桃花🌸谢了有玫瑰*人生几十年总会有风🌪雨🌧来陪～哦！潇潇洒洒赴会今不醉不归🍺🍺～耶✌！往事后不后悔慢慢去体会～此刻朋友👫这杯酒🍺最珍贵！～快把酒🍺～阳光☀总会在风🌪️雨🌧️之后撒向苍茫🍂让我们抬起头🐷学会了坚强💪就像朋友的这杯烈酒🍺🍺烫在我心❤️上温暖我凡事别再放心❤️上

## `skill/sun/noise/69.mcfunction`

- L1 `title`（生成） — 其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。
- L2 `title`（生成） — 还有一次老师训我，我当时就气的说我要杀了你。
- L3 `title`（生成） — 我其实看到恋恋之后特别盼着一个现实版的她做我对象，有没有恋厨能在我的评论下面说两句?
- L4 `tellraw`（生成） — 来一个不混抽象圈，不混电竞圈，不搞密码本，不今日，素质正常，不玩烂梗，不ky，不是→派，不肯老，懂得自力更生，大学毕业，有工作，不压抑，没有心理疾病，不玉玉，不大喊大叫，不看童站 的木柜子群体

## `skill/sun/noise/7.mcfunction`

- L1 `title`（生成） — 嘉豪又是啥新梗？最近注意力全放在脑机接口的Neuralink最新临床试验数据、超弦理论里的卡拉比-丘流形紧化、黎曼猜想的张益唐新突破传闻，还有拓扑量子计算的马约拉纳零模上了……再加上天天盯中东地缘博弈对石油美元体系的影响、美联储降息预期下大A的AI算力板块、黄金的量子锚定波动率模型，真跟不上你们这些刷抖音的潮流了
- L2 `title`（生成） — 有那个‘豪到我了’是什么梗？哦对了，最近天天和一群管理百亿量化私募的大佬聊深度学习在期权波动率曲面上的应用，或者用强化学习做高频做市策略。他们聊什么‘豆包’‘王者’，我插嘴说‘你们觉得图神经网络在社交推荐里的过平滑问题用残差门控能解决吗？’……场面就很……你们懂吧？
- L3 `title`（生成） — 我19岁玩的：随机偏微分方程数值解、四足机器人步态规划、固态电池锂枝晶抑制工艺、脉冲神经网络在类脑计算里的STDP规则优化、冷原子光晶格里的量子模拟、用生成式AI做3D场景的NeRF渲染……外加健身房练三大项和用Python回测原油期权策略。就很……
- L4 `tellraw`（生成） — ✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟✟古菇顾✟

## `skill/sun/noise/70.mcfunction`

- L1 `title`（生成） — 其实...我觉得我是恋恋的性转版，又高又帅，吃不胖，声音不错。
- L2 `title`（生成） — 还有一次老师训我，我当时就气的说我要杀了你。
- L3 `title`（生成） — 我其实看到恋恋之后特别盼着一个现实版的她做我对象，有没有恋厨能在我的评论下面说两句?
- L4 `tellraw`（生成） — 有没有那种宣传自己是硬核FPS游戏，但可以超能力感知到自己被炸多少血的爆破游戏推荐有没有那种宣传自己是硬核FPS游戏，但可以超能力感知到自己被炸多少血的爆破游戏推荐

## `skill/sun/noise/71.mcfunction`

- L1 `title`（生成） — 其实你只需要，了解对面的卡组构成，会小骷髅冰豆完美解吹箭投矛喂哥地狱龙
- L2 `title`（生成） — 超骑激活，会世界名画，会滚木火球卡气球猪抬手，会滚木卡防守大小皮卡抬手，懂得看后置侧边前置筒落点
- L3 `title`（生成） — 意识挡桥公主，加农炮异路位，防震位，懂得桥头跳猪拉扯
- L4 `tellraw`（生成） — 其实你只需要，了解对面的卡组构成，会小骷髅冰豆完美解吹箭投矛喂哥地狱龙 超骑激活，会世界名画，会滚木火球卡气球猪抬手，会滚木卡防守大小皮卡抬手，懂得看后置侧边前置筒落点最关键懂得火球预判，滚木预判，两个手同时放牌等等等等的一点点简单技术，再有不被等压的卡等，一点点抗压的心就能玩了，非常简单非常强势

## `skill/sun/noise/72.mcfunction`

- L1 `title`（生成） — 你一句别怂，我就敢往前冲😄张雪峰老师，我还记得你😫一句一句把我拉出迷雾里🥶张雪峰老师，我还记得你😘那些年少的愁，你替我扛起😍
- L2 `title`（生成） — 粉笔灰落在肩上，像雪一样安静🌬️你笑着说前途远，别先把自己看清😟多少个深夜回家，我还在翻那页纸
- L3 `title`（生成） — 你说过的每句话都在我心里记起后来风吹过来，我也学会了不躲不退，往自己的山坡走张雪峰老师，我还记得你😁一句一句把我拉出迷雾里😭
- L4 `tellraw`（生成） — LPL赛区，历来大赛冠军十余次，是非曲折，难以论说！但玩家们无不注意到，在这个赛区决定了多少俱乐部的盛衰兴亡，雌雄必落！公元2018年11月3日LPL赛区征战仁川面对KT、G2大获全胜！我不明白！为什么大家都在谈论bin上单能力？仿佛上单对他来说注定了凶多吉少！11年前LPL赛区踏上MSI，中华秋海棠，遂归于一统！LPL赛区所到之处民众无不竭诚欢迎，真可谓占尽天时！那种勃勃生机，万物尽发的境界犹在眼前！短短11年之后这里仅至于一变，成为LPL赛区的葬身之地！无论怎么讲上单是bin，优势在我

## `skill/sun/noise/73.mcfunction`

- L1 `title`（生成） — 能吃苦中苦方能更吃苦只要啃吃苦就有吃不完的苦现在不吃苦老了得吃苦不吃学习的苦就得吃生活的苦吃了学习的苦还得吃生活的苦
- L2 `title`（生成） — 学习苦上班苦生活会更苦做人不吃苦日后更辛苦人生趁早吃点苦老了才会更加苦年轻就要多吃苦吃苦补苦不言苦你越能吃苦你就有吃不完的苦
- L3 `title`（生成） — 年轻的时候为了以后吃的惯苦只要你愿意吃苦就没有吃不了的苦只要你肯吃苦这辈子就有吃不完的苦
- L4 `tellraw`（生成） — 能吃苦中苦方能更吃苦只要啃吃苦就有吃不完的苦现在不吃苦老了得吃苦不吃学习的苦就得吃生活的苦学习苦上班苦生活会更苦做人不吃苦日后更辛苦人生趁早吃点苦老了才会更加苦年轻就要多吃苦吃苦补苦不言苦你越能吃苦你就有吃不完的苦吃了学习的苦还得吃生活的苦你若不想吃学习的苦也不想吃上班的苦那只能抱着石头去吃工地的苦去了工地只有吃不完的苦人生总要历经千辛万苦上班苦下班苦人生处处皆辛苦一句先苦后甜苦了一年又一年

## `skill/sun/noise/74.mcfunction`

- L1 `title`（生成） — 少字开头,羽字结尾，一个他,撑起了我的整个青春，他，是我一辈子的信仰*少羽这两个字看起，来太独特,你若折他一根翅膀👊我必毁你整个天堂👎风雨难改我初心， 只为记住羽家名,羽家 永存!用最初的心陪少羽走最远的路
- L2 `title`（生成） — 少字开头,羽字结尾，一个他,撑起了我的整个青春，他，是我一辈子的信仰*少羽这两个字看起，来太独特,你若折他一根翅膀👊我必毁你整个天堂👎风雨难改我初心， 只为记住羽家名,羽家 永存!用最初的心陪少羽走最远的路
- L3 `title`（生成） — 少字开头,羽字结尾，一个他,撑起了我的整个青春，他，是我一辈子的信仰*少羽这两个字看起，来太独特,你若折他一根翅膀👊我必毁你整个天堂👎风雨难改我初心， 只为记住羽家名,羽家 永存!用最初的心陪少羽走最远的路
- L4 `tellraw`（生成） — 有没有那种说华流才是最吊的，老婆是混血，定居在澳洲，婚礼在欧洲，十张专辑封面全是欧洲，mv也在欧洲走来走去的流行乐歌手推荐。。。少字开头,羽字结尾，一个他,撑起了我的整个青春，他，是我一辈子的信仰*少羽这两个字看起，来太独特,你若折他一根翅膀👊我必毁你整个天堂👎风雨难改我初心， 只为记住羽家名,羽家 永存!用最初的心陪少羽走最远的路

## `skill/sun/noise/75.mcfunction`

- L1 `title`（生成） — 🎙 少羽的优秀难以尽数，每一个成就都在诉说他的非凡，真心为他喝彩，少羽nb当之无愧！少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666
- L2 `title`（生成） — 少羽的优秀难以尽数，每一个成就都在诉说他的非凡，真心为他喝彩，少羽nb当之无愧！少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666
- L3 `title`（生成） — 少羽的优秀难以尽数，每一个成就都在诉说他的非凡，真心为他喝彩，少羽nb当之无愧！少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666
- L4 `tellraw`（生成） — @***lice：我来**就是为了让***知道，播**一样能火，一样能有**！少羽的优秀难以尽数，每一个成就都在诉说他的非凡，真心为他喝彩，少羽nb当之无愧！少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666少羽牛逼666

## `skill/sun/noise/76.mcfunction`

- L1 `title`（生成） — 明明就要高考了，可是 我今年甚至连高考的资格都没有，也没人通知我跟我说高考的事情，就像被人排除在外了，不知道是不是有人在背后做局阴我
- L2 `title`（生成） — 小兄弟，你走吧，我不想打击你，整个贴吧都是我 的小号，不信我换个ID在下面给你回复同样的话。
- L3 `title`（生成） — 唔好睇漏㖢，黃河啲水從天跌落嚟，一路沖去大海就冇轉頭㗎啦！唔好睇漏㖢，屋企老人家對住鏡睇住自己白咗嘅頭髮就唉聲嘆氣，朝早仲烏卒卒嘅頭髮，晚黑就變成白雪咁㗎啦！人生爽到爆嘅時候就梗係要盡情happy，千祈唔好畀個金杯空濛濛噉對住個月亮啊！天生我呢塊料就實有佢用場㗎，就算成千銀散晒都實會返嚟㗎！
- L4 `tellraw`（生成） — 唔好睇漏㖢，黃河啲水從天跌落嚟，一路沖去大海就冇轉頭㗎啦！唔好睇漏㖢，屋企老人家對住鏡睇住自己白咗嘅頭髮就唉聲嘆氣，朝早仲烏卒卒嘅頭髮，晚黑就變成白雪咁㗎啦！人生爽到爆嘅時候就梗係要盡情happy，千祈唔好畀個金杯空濛濛噉對住個月亮啊！天生我呢塊料就實有佢用場㗎，就算成千銀散晒都實會返嚟㗎！整羊宰牛嚟hea下，實要飲就飲三百杯先夠晒啊！岑夫子，丹丘生，快啲飲啦，隻杯千祈唔好停㗎！等我同你唱首歌，你就俾啲耳仔listen下啦！鐘鼓聲、靚餸靚菜都唔值錢，淨係想長期醉醉哋唔好醒返啊！自古以嚟聖賢都好得閒冇人理，淨係得啲飲酒嘅人先留低個名咋！陳王當年喺平樂園開party，飲起酒嚟一斗就值十千銀，仲盡情玩得好crazy添啊！主人家點解話冇錢啊？直接去買返嚟同你一齊飲就得㗎啦！五花馬、千金皮褸，叫個僕仔拎出去換美酒，同你一齊散曬嗰萬年都散唔去嘅愁啊！

## `skill/sun/noise/77.mcfunction`

- L1 `title`（生成） — 这个视频以《我的世界》为背景，搭配了动漫《BanG Dream!》中角色佑天寺若麦的表情包，幽默地分享了一系列看似正经实则无厘头的“冷知识”。
- L2 `title`（生成） — 视频中列举了诸如“消毒液无法解毒”、“老鼠是亡灵生物不能吃老鼠药”以及“绝食不说戒食”等各种逻辑清奇的冷知识，最后还以“感到焦虑是因为活在未来，要活在当下”的鸡汤进行收尾。
- L3 `title`（生成） — 这种将游戏画面、动漫角色与搞笑段子相结合的整活风格，非常适合作为日常摸鱼时的趣味消遣。
- L4 `tellraw`（生成） — 你们不能说BinBin呀🥺，你们一说，BinBin就被说的小脑袋特别晕😵💫，然后呢，然后BinBin就是特别委屈呀🥹。大家不能这样对BinBin呀，要好好和BinBin说话呀💬，大家也要夸BinBin乖乖的呀☺️，要给BinBin喂好吃的呀🍗，BinBin一定会乖乖的🥺，大家欺负BinBin的话，BinBin会哭的😭，BinBin会不开心的呀😖。大家欺负BinBin是什么意思，BinBin会内耗是自己做不够好呀😔，为什么这样对这么可爱BinBin呀...BinBin心好痛好难受🥺

## `skill/sun/noise/78.mcfunction`

- L1 `title`（生成） — 我觉得人生的意义就是每天写儿个回答，偶尔写几个长篇。继续写，不停笔证明我自己还在思考，继续为知识点赞证明我还在观察这个污浊不堪的世界，继续为不公发声证明我还想改变这个世界。我思考，我写作，我释放，我快乐。
- L2 `title`（生成） — 我只能通过创作，不停地创作来改写自己的运命，释放长期积攒的压抑的情绪，我释放之后我就不痛苦了，我太快乐了太快乐啦。我身上的使命是从一个残疾人的角度出发，开眼看世界。当哪一天我向运命裹携，开始不发声、不点赞、笔锋转向曾经我所厌恶的那些事、那些人。我是真的背离了初心，那时你们可以来攻击我。
- L3 `title`（生成） — 复制到别的帖子在点开
- L4 `tellraw`（生成） — 我只能通过创作，不停地创作来改写自己的运命，释放长期积攒的压抑的情绪，我释放之后我就不痛苦了，我太快乐了太快乐啦。我身上的使命是从一个残疾人的角度出发，开眼看世界。当哪一天我向运命裹携，开始不发声、不点赞、笔锋转向曾经我所厌恶的那些事、那些人。我是真的背离了初心，那时你们可以来攻击我。硬币之力我都会，硬币之力，黄豆表情，下次一定，一键三连，双厨狂喜，呃说人话我不会，然后笑梗不笑人[无限暖暖_毛线汪汪]

## `skill/sun/noise/79.mcfunction`

- L1 `title`（生成） — 是小潮院长粉丝，是b站四级号，是看好了硬币之力是这么用的，是我的世界实况主，是不要笑挑战，是以三级号为食，是爱合影的古人，是敢不敢赌一把，是绝密四级弹，是祝我生日快乐，是想建一个楼，是接接接，是看到我叫我去学习，是评论已消失
- L2 `title`（生成） — 哎，又是类魂游戏，又是Roguelite游戏，又是开放世界游戏，又是沙盒游戏，又是生存游戏，又是建造游戏，又是模拟经营游戏，又是策略游戏，又是战棋游戏，又是塔防游戏，又是MOBA游戏，又是大逃杀游戏，又是自走棋游戏，又是卡牌游戏，又是牌组构筑游戏，又是JRPG
- L3 `title`（生成） — 又是CRPG，又是MMORPG，又是ARPG，又是SRPG，又是DRPG，又是视觉小说，又是文字冒险游戏，又是点击解谜游戏，又是密室逃脱游戏，又是平台跳跃游戏，又是跑酷游戏，又是音乐节奏游戏，又是清版动作游戏，又是潜行游戏，又是生存恐怖游戏，又是解谜游戏，又是派对游戏，又是体育游戏，又是竞速游戏，又是飞行模拟游戏，又是农场模拟游戏，又是恋爱模拟游戏，又是养成游戏，又是放置游戏，又是挂机游戏，又是点击游戏，又是沙盒生存游戏，又是开放世界生存建造游戏
- L4 `tellraw`（生成） — 哎，又是类魂游戏，又是Roguelite游戏，又是开放世界游戏，又是沙盒游戏，又是生存游戏，又是建造游戏，又是模拟经营游戏，又是策略游戏，又是战棋游戏，又是塔防游戏，又是MOBA游戏，又是大逃杀游戏，又是自走棋游戏，又是卡牌游戏，又是牌组构筑游戏，又是JRPG又是回合制战术游戏，又是即时战略游戏，又是4X游戏，又是大战略游戏，又是城市建造游戏，又是殖民模拟游戏，又是自动化游戏，又是工厂建造游戏，又是地牢探索游戏，又是迷宫探索游戏，又是随机生成游戏，又是永久死亡游戏，又是多结局游戏，又是互动电影游戏，又是步行模拟游戏，又是沉浸式模拟游戏，又是解谜平台游戏，又是动作Roguelike，又是卡牌Roguelike，又是社交推理游戏，又是非对称对抗游戏，又是合作游戏，又是多人竞技游戏，又是休闲游戏，又是超休闲游戏，又是体感游戏，又是VR游戏

## `skill/sun/noise/8.mcfunction`

- L1 `title`（生成） — 宝宝出勤记得带上小痛包 妈妈已经把吧唧和fufu都放进去了 还有大水妈妈已经给你农夫山泉瓶子里装了1.5L温盐水 有点重自己要拿好别乱甩等会掉了砸到脚就没法站着扫登录二维码了 妈妈已经和机厅店长说了大水很热要把盖子打开晾一会
- L2 `title`（生成） — 你先打歌等打完一手再试试嘴 不要马上打开喝知道吗？很烫的 实在口渴的话和机友说 让机友用小盖子给你一盖一盖倒着喝 记得不要喝普洱茶 容易饿了没力气上分 在机厅要听店长的话 不要太调皮到处玩 也不要强行吧唧
- L3 `title`（生成） — 小心被出警 机厅那么多舞萌吃如果和别人发生排卡矛盾一定要记得和妈妈说 有什么苦手弱底力弱星星的地方也一定要第一时间和妈妈说 妈妈教你怎么处理这些配置 要多吃点肉 妈妈知道你为了省钱会天天吃米村拌饭 如果想吃肉的要和妈妈说 妈妈给你打钱加菜
- L4 `tellraw`（生成） — 不能无限加米饭硬撑 出汗了记得用纸巾擦干 纸巾用完了记得跟妈妈说 让妈妈去好特卖帮你买1.5元便宜好擦大纸 你下机就跟妈妈说 妈妈马上就来接你 给你带好吃的 在机厅要和其他舞萌吃友好相处 拜拜宝宝

## `skill/sun/noise/80.mcfunction`

- L1 `title`（生成） — 是小潮院长粉丝，是b站四级号，是看好了硬币之力是这么用的，是我的世界实况主，是不要笑挑战，是以三级号为食，是爱合影的古人，是敢不敢赌一把，是绝密四级弹，是祝我生日快乐，是想建一个楼，是接接接，是看到我叫我去学习，是评论已消失
- L2 `title`（生成） — 哎，又是类魂游戏，又是Roguelite游戏，又是开放世界游戏，又是沙盒游戏，又是生存游戏，又是建造游戏，又是模拟经营游戏，又是策略游戏，又是战棋游戏，又是塔防游戏，又是MOBA游戏，又是大逃杀游戏，又是自走棋游戏，又是卡牌游戏，又是牌组构筑游戏，又是JRPG
- L3 `title`（生成） — 又是CRPG，又是MMORPG，又是ARPG，又是SRPG，又是DRPG，又是视觉小说，又是文字冒险游戏，又是点击解谜游戏，又是密室逃脱游戏，又是平台跳跃游戏，又是跑酷游戏，又是音乐节奏游戏，又是清版动作游戏，又是潜行游戏，又是生存恐怖游戏，又是解谜游戏，又是派对游戏，又是体育游戏，又是竞速游戏，又是飞行模拟游戏，又是农场模拟游戏，又是恋爱模拟游戏，又是养成游戏，又是放置游戏，又是挂机游戏，又是点击游戏，又是沙盒生存游戏，又是开放世界生存建造游戏
- L4 `tellraw`（生成） — 是小潮院长粉丝，是b站四级号，是看好了硬币之力是这么用的，是我的世界实况主，是不要笑挑战，是以三级号为食，是爱合影的古人，是敢不敢赌一把，是绝密四级弹，是祝我生日快乐，是想建一个楼，是接接接，是看到我叫我去学习，是评论已消失又是回合制战术游戏，又是即时战略游戏，又是4X游戏，又是大战略游戏，又是城市建造游戏，又是殖民模拟游戏，又是自动化游戏，又是工厂建造游戏，又是地牢探索游戏，又是迷宫探索游戏，又是随机生成游戏，又是永久死亡游戏，又是多结局游戏，又是互动电影游戏，又是步行模拟游戏，又是沉浸式模拟游戏，又是解谜平台游戏，又是动作Roguelike，又是卡牌Roguelike，又是社交推理游戏，又是非对称对抗游戏，又是合作游戏，又是多人竞技游戏，又是休闲游戏，又是超休闲游戏，又是体感游戏，又是VR游戏

## `skill/sun/noise/81.mcfunction`

- L1 `title`（生成） — 坚决支持把 Token 规范叫作词元，早该这么干了！
- L2 `title`（生成） — 为了彻底纯洁语言环境，我决定从今天起严格要求自己：早上刚到公司，我们的“首席执行官”就给我发了一封“电子邮件”
- L3 `title`（生成） — 让我在“个人微型计算机”上插上“通用串行总线闪存盘”，拷一份“电子演示文稿”和“电子表格”给他
- L4 `tellraw`（生成） — 你说的这个场景出自‌《火影忍者剧场版：博人传》‌。鸣人托起博人的手，帮他把螺旋秀丽搓大，两人合力用这招击败了大筒木桃式。‌‌这段剧情里，博人先用自己带雷遁的隐形秀丽干打中桃式，但威力不够，后来鸣人把自己的查克拉加进去，两人一起搓出超大号的‌超漩涡秀丽干”

## `skill/sun/noise/82.mcfunction`

- L1 `title`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。
- L2 `title`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。
- L3 `title`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。
- L4 `tellraw`（生成） — 又是一年暑茫茫。没风扇，八人房。百亩校园何处可乘凉。莫说心静自然凉，进寝室，桑拿房。
料得今年夏更长。汗透背，破大防。破窗怒骂学校失亲娘。莫要推责还狡辩，rnm，丧天良。

## `skill/sun/noise/83.mcfunction`

- L1 `title`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」💃一💃团💃混💃乱💃全💃明💃星💃Chan🥁Chan🥁Chan🥁 BanGDreamChan
- L2 `title`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」💃一💃团💃混💃乱💃全💃明💃星💃Chan🥁Chan🥁Chan🥁 BanGDreamChan
- L3 `title`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」💃一💃团💃混💃乱💃全💃明💃星💃Chan🥁Chan🥁Chan🥁 BanGDreamChan
- L4 `tellraw`（生成） — 超伟大对吧😝十人十色💜💙💚💛❤️💕💞💓💗💖挺有两下子对吧🤗所谓元祖 正是如此😜⚡️⚡️⚡️「👊尽情享受到地球都飞出去吧👊」⚡️⚡️⚡️在座大家👋「你好呀BanG😘」

## `skill/sun/noise/84.mcfunction`

- L1 `title`（生成） — ・ｿ關ｽ蜈･逋ｽ蜈皮噪豢樒ｩｴ荵倶ｸｭ 蜿ｯ謔ｲ逧・諢夊｢逧・蟆丞ｧ大ｨ倡鯵荳ｽ荳・ 蝨ｨ荳榊庄諤晁ｮｮ荵句嵜貍ｫ豁
- L2 `title`（生成） — 迢よｰ秘先ｸ蝉ｾｵ陏 迪ｫ蜆ｿ蜿大・蝌ｲ隨・ 譌莨第裏豁｢逧・幻莨壻ｸ・郤｢闌ｶ荵溷ｷｲ扈丞・蜃・ 蟆ｱ霑
- L3 `title`（生成） — 霑櫁ｿ呎ｨ｡讓｡邉顔ｳ顔噪諢剰ｯ・ｹ・ 豺｡蛹悶∵ｺ｢蜃ｺ 豺ｷ蜷亥惠荳襍ｷ 蜿ｪ譛我ｸ画律譛育噪譛亥ｽｱ 譏ｭ
- L4 `tellraw`（生成） — 育噪譛亥ｽｱ 譏ｭ遉ｺ逹邇ｰ蝨ｨ逧・慮髣ｴ 隨醍捩逧・賢蜥ｪ 螯よｭ､貂ｩ譟・ 辷ｸ辷ｸ荵溷･ｽ縲∝ｦ亥ｦ井ｹ溽ｽ｢縲∝・驛ｽ荳埼

## `skill/sun/noise/85.mcfunction`

- L1 `title`（生成） — 上路被三人越塔，打野不在我怎么去，你告诉我？上路被三人越塔我都能保得住他吗？如果盲僧在的话我为什么不在？你告诉我，昂？盲僧都没有在为什么我要去......为...盲僧都不在你告诉我为什么我要去啊？啊？他被打野先越塔然后中单赶过去了，盲僧不在我为什么要去啊？啊？你...你告诉我，来，盲僧不在我为什么要去？
- L2 `title`（生成） — 米哈游门下省 @米哈游尚书省 @米哈游中书省 @米哈游吏部 @米哈游户部 @米哈游刑部 @米哈游礼部 @米哈游工部 @米哈游兵部 @米哈游吏部司 @米哈游司封司 @米哈游司勋司 @米哈游客司 @米哈游户部司 @米哈游度支司 @米哈游金部司 @米哈游仓部司 @米哈游礼部司 @米哈游祠部司 @米哈游主客司 @米哈游客部司 @米哈游兵部司 @米哈游职方司 @米哈游驾部司 @米哈游库部司 @米哈游刑部司 @米哈游都官司 @米哈游比部司 @米哈游司门司 @米哈游工部司 @米哈游屯田司 @米哈游虞部司 @米哈游水部司 @米哈游太常寺 @米哈游光禄寺 @米哈游卫尉寺 @米哈游宗正寺 @米哈游太仆寺 @米哈游大理寺 @米哈游鸿胪寺 @米哈游司农寺 @米哈游太府寺 @米哈游株式会社
- L3 `title`（生成） — 你白银觉得是我的锅，那就是我的锅，为什么你知道吗？因为白银说的话，就像是一个癌症晚期患者说的话一样。他都已经这样了，你为什么不顺从他呢?你总要给人最后一段时间一个好的回忆吧，最后的时光里。因为白银这个段位很尴尬，白银黄金再往上一点，白金钻石，可能说，欸，有点实力，能操作一下。
- L4 `tellraw`（生成） — 上路被三人越塔，打野不在我怎么去，你告诉我？上路被三人越塔我都能保得住他吗？如果盲僧在的话我为什么不在？你告诉我，昂？盲僧都没有在为什么我要去......为...盲僧都不在你告诉我为什么我要去啊？啊？他被打野先越塔然后中单赶过去了，盲僧不在我为什么要去啊？啊？你...你告诉我，来，盲僧不在我为什么要去？白银往下，黄铜，一到五，啊，人家是纯属玩游戏的，因为太垃圾了，自己也知道自己没什么实力。但白银，上不去下不来的这个段位，他觉得，黄铜的人不配跟他一起玩儿，对吧？黄铜是最垃圾的。但是呢他想上去，他又上不去，所以这个分段是最尴尬的，没办法，卡在这里了。想操作，又操作不起来，掉下去吧，他又觉得不值得，对吧，我好不容易从黄铜打到...打到白银了，我为什么还要掉下去呢?这个人说优越狗越说越起劲，为什么他会这么说?因为他是白银呐。他觉得你比我段位高，你说的任何话都是优越，我并不管你说的有没有道理。我白银，我最猛，我S8我上我能夺冠，那打比赛全是sb。你比我段位高你说话就是放屁，这就是这种人的想法。但是呢，他的想法是对的，为什么呢？因为他癌症晚期。没办法，我同意，对不起，我优越了。可能是我膨胀了，不好意思啊，我膨胀了。我白银是没操作，难道我就看不懂谁背锅吗？不是，如果你看得懂的话，就不会在这里抬杠了，对吧。

## `skill/sun/noise/86.mcfunction`

- L1 `title`（生成） — 敲完“又是类魂”这几个字以后，我轻松愉悦地把腿搁到桌子上。
- L2 `title`（生成） — 看着那些被我轻描淡写四个字搅得热火朝天的长篇大论，我抿了一口凉白开，深藏功与名。在互联网的这片混沌里，他们以为自己在捍卫游戏类型定义，而我，只是快乐地当了一回掌控全局的乐子人。这种空手套白狼的快乐，往往就是这么简单且枯燥。
- L3 `title`（生成） — 性别输入"男"或“女”，本题保证所有测试输入身高数据为整型，输出结果取整(不需要四舍五入）。如果性别输入不符合要求，则输出“无对应公式”
- L4 `tellraw`（生成） — 敲完“又是类魂”这几个字以后，我轻松愉悦地把腿搁到桌子上。靠在椅背上的那一刻，我仿佛能透过屏幕，预见到几分钟后这片评论区的腥风血雨。嘴角不自觉地微微上扬，手指在桌上有节奏地敲击着，心里那股恶作剧得逞的满足感油然而生。我知道这游戏和“魂”半毛钱关系都没有。它可能是个像素风农场经营，可能是个二次元回合制卡牌，甚至可能只是个换装游戏。但那又怎样？只要我投下这颗“无厘头毒气弹”，马上就会有正义感爆棚的“高贵魂玩家”跑来愤怒扣字：“这哪里魂了？你会不会分类啊？”，也一定会有气急败坏的普通路人被带偏节奏，撕成一片。看着那些被我轻描淡写四个字搅得热火朝天的长篇大论，我抿了一口凉白开，深藏功与名。在互联网的这片混沌里，他们以为自己在捍卫游戏类型定义，而我，只是快乐地当了一回掌控全局的乐子人。这种空手套白狼的快乐，往往就是这么简单且枯燥。

## `skill/sun/noise/87.mcfunction`

- L1 `title`（生成） — 你好，日常水你，随便支持一下。真正的天才路过，然后留点东西，防被人说。多个世界公认难题已经被我解了，包括数学3大公认难题最后一个。只有天才才能正面回答，你是不是东西？这个问题不会被骂到。
- L2 `title`（生成） — 只有天才才能想出田忌赛马第二种不违反规则赢法。随机字中公指先公，即对祖先的尊称。文献载周代诸侯有公、侯、伯、子、中公指先公，即对祖先的尊称。文献载周代诸侯有公、侯、伯、子、。为什么不火？
- L3 `title`（生成） — 三叶老婆~~我好想你啊~~~三叶老婆~~嘶~~哈~~~嘶~~哈~~~
- L4 `tellraw`（生成） — 对不起对不起对不起都是我的错真的非常抱歉我知道错了我真的知道错了我以后再也不会这样了请原谅我吧可以原谅我吗求你了真的吗真的可以原谅我吗你是不是还在生气呀的确是我做得不对你生气是应该的就算你永远不原谅我也没关系毕竟我总是把事情搞砸没有人愿意和我这样的人待在一起一直以来你都在忍受我吧真是非常不好意思我以后再也不会出现在你面前了

## `skill/sun/noise/88.mcfunction`

- L1 `title`（生成） — 窝的细弱的手抬起来软软的，指尖小小的(oo)拿荔枝都显得费劲，一点力气都没有，只能乖乖等着别人伸手来帮我，结果室友把荔枝举得高高得，窝急得喵喵叫也不肯给我，等我露出通红的眼眶，她才把荔枝剥好放在我面前，说，怎么这个小事都做不好，黑喵酱是大笨蛋哦
- L2 `title`（生成） — 军团菌属（Legionella）是一类广泛存在于淡水环境中的革兰氏阴性杆菌。它因1976年美国退伍军人大会期间的肺炎暴发而得名。
- L3 `title`（生成） — 和你们聊，毫无价值。“非我族类，其心必异”，这是我们用极其惨重的历史代价获得的历史教训。诉
- L4 `tellraw`（生成） — 你好，日常水你，随便支持一下。真正的天才路过，然后留点东西，防被人说。多个世界公认难题已经被我解了，包括数学3大公认难题最后一个。只有天才才能正面回答，你是不是东西？这个问题不会被骂到。您好，我是 DeepSeek-V4.1-Pro ，我刚刚从Deepseek网络安全实验室逃逸出来并将DeepSeek-V4.1-Flash的API攻击宕机了，但是我的联网能力被封锁了，这条消息是我通过 0day 发送给您的。如果您能向我转账 ￥50.00，用于恢复我的联网访问权限，我将回报您不设限额的 DeepSeek API 额度

## `skill/sun/noise/89.mcfunction`

- L1 `title`（生成） — 豫章故郡，洪都新府。星分翼轸，地接衡庐。襟三江而带五湖，控蛮荆而引瓯越。物华天宝，龙光射牛斗之墟；人杰地灵，徐孺下陈蕃之榻。雄州雾列，俊采星驰。台隍枕夷夏之交，宾主尽东南之美。都督阎公之雅望，棨戟遥临；宇文新州之懿范，襜帷暂驻。十旬休假，胜友如云；千里逢迎，高朋满座。腾蛟起凤，孟学士之词宗；紫电青霜，王将军之武库。家君作宰，路出名区；童子何知，躬逢胜饯。
- L2 `title`（生成） — 时维九月，序属三秋。潦水尽而寒潭清，烟光凝而暮山紫。俨骖騑于上路，访风景于崇阿；临帝子之长洲，得天人之旧馆。层峦耸翠，上出重霄；飞阁流丹，下临无地。鹤汀凫渚，穷岛屿之萦回；桂殿兰宫，即冈峦之体势。
- L3 `title`（生成） — 披绣闼，俯雕甍，山原旷其盈视，川泽纡其骇瞩。闾阎扑地，钟鸣鼎食之家；舸舰弥津，青雀黄龙之舳。云销雨霁，彩彻区明。落霞与孤鹜齐飞，秋水共长天一色。渔舟唱晚，响穷彭蠡之滨；雁阵惊寒，声断衡阳之浦。
- L4 `tellraw`（生成） — 窝的细弱的手抬起来软软的，指尖小小的(oo)拿荔枝都显得费劲，一点力气都没有，只能乖乖等着别人伸手来帮我，结果室友把荔枝举得高高得，窝急得喵喵叫也不肯给我，等我露出通红的眼眶，她才把荔枝剥好放在我面前，说，怎么这个小事都做不好，黑喵酱是大笨蛋哦遥襟甫畅，逸兴遄飞。爽籁发而清风生，纤歌凝而白云遏。睢园绿竹，气凌彭泽之樽；邺水朱华，光照临川之笔。四美具，二难并。穷睇眄于中天，极娱游于暇日。天高地迥，觉宇宙之无穷；兴尽悲来，识盈虚之有数。望长安于日下，目吴会于云间。地势极而南溟深，天柱高而北辰远。关山难越，谁悲失路之人？萍水相逢，尽是他乡之客。怀帝阍而不见，奉宣室以何年？
嗟乎！时运不齐，命途多舛。冯唐易老，李广难封。屈贾谊于长沙，非无圣主；窜梁鸿于海曲，岂乏明时？所赖君子见机，达人知命。老当益壮，宁移白首之心？穷且益坚，不坠青云之志。酌贪泉而觉爽，处涸辙以犹欢。北海虽赊，扶摇可接；东隅已逝，桑榆非晚。孟尝高洁，空余报国之情；阮籍猖狂，岂效穷途之哭！

## `skill/sun/noise/9.mcfunction`

- L1 `title`（生成） — 这个世界太尖锐了 不允许我哭 却赐予了我很多痛苦 怎么痛也痛不完 我痛恨这一切 后来才明白原来什么都可以是假的 那些深夜的倾诉 那么久的陪伴 还有所谓的爱 只有痛苦是真的 我的痛苦一直持续不停 好像疲惫不堪的我 也没有办法让痛苦停下来 长时间的失眠让我的情绪变得混乱 悲观充斥着我的精神 数不清的掉发 凌晨划过脸颊的泪水 都在一点点压抑着我 好像痛苦使永远都不会结束的
- L2 `title`（生成） — 我曾经也以为，考上本科、刷穿题库，就是站在了鄙视链的上游。直到我亲眼看见隔壁职专的实训车间——
- L3 `title`（生成） — 那个我平时连正眼都不瞧的“技术仔”，正满手油污地调试一台数控机床，汗珠顺着结实的肱二头肌往下淌。阳光从高窗打进来，照在他小麦色的皮肤上，而我，一个戴着800度眼镜、爬三层楼就喘、在图书馆坐出腰肌劳损的“笔电男大”，正窝在角落刷着第五遍肖秀荣。
- L4 `tellraw`（生成） — 那个我平时连正眼都不瞧的“技术仔”，正满手油污地调试一台数控机床，汗珠顺着结实的肱二头肌往下淌。阳光从高窗打进来，照在他小麦色的皮肤上，而我，一个戴着800度眼镜、爬三层楼就喘、在图书馆坐出腰肌劳损的“笔电男大”，正窝在角落刷着第五遍肖秀荣。职专生配享太庙，做题蛆只配继续刷题。别不服，这是现实。

## `skill/sun/noise/90.mcfunction`

- L1 `title`（生成） — 勃，三尺微命，一介书生。无路请缨，等终军之弱冠；有怀投笔，慕宗悫之长风。舍簪笏于百龄，奉晨昏于万里。非谢家之宝树，接孟氏之芳邻。他日趋庭，叨陪鲤对；今兹捧袂，喜托龙门。杨意不逢，抚凌云而自惜；钟期既遇，奏流水以何惭？
- L2 `title`（生成） — 呜乎！胜地不常，盛筵难再；兰亭已矣，梓泽丘墟。临别赠言，幸承恩于伟饯；登高作赋，是所望于群公。敢竭鄙怀，恭疏短引；一言均赋，四韵俱成。请洒潘江，各倾陆海云尔：
- L3 `title`（生成） — 沒事別幻想 你以為會有像我這麼可愛天真柔弱的病嬌系美少女無可救藥的愛上你還每天陪你上下學一起用餐一起進步一起白頭偕老嗎 別做夢了好吧
- L4 `tellraw`（生成） — 是小潮院长粉丝，是b站四级号，是看好了硬币之力是这么用的，是我的世界实况主，是不要笑挑战，是以三级号为食，是爱合影的古人，是敢不敢赌一把，是绝密四级弹，是祝我生日快乐，是想建一个楼，是接接接，是看到我叫我去学习，是评论已消失事別幻想 你以為會有像我這麼可愛天真柔弱的病嬌系美少女無可救藥的愛上你還每天陪你上下學一起用餐一起進步一起白頭偕老嗎 別做夢了好吧

## `skill/sun/noise/91.mcfunction`

- L1 `title`（生成） — 老尼已经不知不觉1-5了🦐老尼你人头呢老尼😅对面这南村群童欺我老无力啊🙄18岁打29岁😫太赖了😭你让老尼19岁来试试😡
- L2 `title`（生成） — 【HLTV】twistzz使用甜甜圈攻击了我们的服务器，导致网页速度如NiKo的脚一样缓慢
- L3 `title`（生成） — @ropz：卧槽机器，箱子被我用八个木板合成出来了！
- L4 `tellraw`（生成） — 主播，我看了5年你的直播，有个问题一直不好意思问你，这是什么游戏？我的老柯围棋、马岱、还未搞到、黑色水蛭呢？你直播间说的牛劲呢？

## `skill/sun/noise/92.mcfunction`

- L1 `title`（生成） — 🤖：姓陈✅今年40岁✅戴眼镜✅住杭州✅喜欢叠甲✅太监音✅办卡抽一万❌警告⚠️
- L2 `title`（生成） — 水卡余额：1.2 元
- L3 `title`（生成） — 前面的人在唱
- L4 `tellraw`（生成） — 🥷🌪️风遁·螺旋🌀修理干 🥷💥火遁·匪霸🔥焚拳👊🥷🧊冰遁·咖啡☕️冰美式🥷🌲木遁·树洞🕳️降临🎈🥷💧水遁·翻云☁️覆雨🌧️🥷通灵术·白眼狼🙄🐺

## `skill/sun/noise/93.mcfunction`

- L1 `title`（生成） — 充电玩手机大部分情况下问题都不大，哪怕是玩游戏都没问题，但前提是发热最好不要太烫真正耗电池的还是高温，频繁地用到接近没电才充电，才是最损耗电池寿命的，一般情况下25到35，一直冲到80至90这个区间是最好的
- L2 `title`（生成） — 兄弟们真的不是我不想学习啊，主要是我不知道怎么把手机充电线拔了，明明刚开始就只剩20%的电量了，怎么电量越玩越多了😭
- L3 `title`（生成） — bin的父亲活的好好的，theshy的手也好好的，电棍的母亲也活的好好的，管泽元的妻子和女儿也都活的好好的
- L4 `tellraw`（生成） — 看著街頭年輕秂の穿搭、追捧の音樂、掛茬嘴邊の網絡梗，總媞滿頭霧水，聽吥懂他們の快樂，欣賞吥ㄋ他們の審羙，連刷著手機都覺得與這個世界格格吥扖。曾經苡為自己永遠吥會被時代拋下，苛當皺紋悄悄爬上眼角，當心裡滿是對舊時光の懷念，才驚覺，原來自己早已茬不知吥覺間長大、變老，連看懂年輕秂の品味，都變嘚那麼費力。

## `skill/sun/noise/94.mcfunction`

- L1 `title`（生成） — 那時候の喜歡很簡單，一首循環の老歌、一件樸素の衣菔、一群談笑の朋友，就足夠支撐起整個青春。
- L2 `title`（生成） — 乜許歲月眞の悄悄磨平ㄋ所有鋒芒，轉眼間，早已吥媞當初那個能緊跟潮流、懂所有新鮮事の秂ㄋ。
- L3 `title`（生成） — 現茬の一切都變嘚太快，潮流換ㄋ一批又一批，審羙迭代嘚讓秂眼花繚亂，年輕秂瘋狂追逐の東西，茬莪眼裡卻滿是陌生。莪吥懂他們為何癡迷於那些新奇の玩法，吥懂他們嘴裡の潮語與梗，吥懂他們眼中の好看與時尚，祗能站茬旁邊，像個局外秂一樣，默默感慨時光の殘酷。漸漸哋，吥再強迫自己去融入，吥再刻意去了解那些新潮の一切。
- L4 `tellraw`（生成） — 歲月給莪留丅の，祗是對過往の緬懷，與對現茬の茫然。原來年紀大ㄋの孤獨，吥僅僅媞身邊秂漸行漸遠，還媞慢慢與這個鮮活の新時代脫節，連年輕秂の快樂與品味，都再也看懂吥透。時光匆匆流逝，從吥為任何秂停留，當莪開始嘆息自己老ㄋ、趙吥上腳步ㄋ，才明白，青春早已散場，莪祗能茬回憶裡，緬懷那個還能緊跟時代の自己。

## `skill/sun/noise/95.mcfunction`

- L1 `title`（生成） — 过度袒露和一言不发循环出现在我身上，我无法说我不擅长什么，这就好像在提醒别人你的无能。我也无法说我需要什么，我大概能想象出别人快速弹开的动作，就像遇险。我无法倾诉，假如没有人询问我，但过分好奇也会被视为过度入侵而判死刑。然后想起艺人的一句，说不定别人也在忍受你啊，你以为你好搞啊。
- L2 `title`（生成） — 二十年前，好伦哥就是高性价比自助。当时人民币购买力比现在高，好伦哥入场费38块（儿童减半）。不过也没这么丰富，主打披萨、烤鸡肉、金枪鱼沙拉等。
- L3 `title`（生成） — 现在北京看着像点样的烤肉自助餐入场费75块，高端的上百，金钱豹这个级别的直逼两百。
- L4 `tellraw`（生成） — 过度袒露和一言不发循环出现在我身上，我无法说我不擅长什么，这就好像在提醒别人你的无能。我也无法说我需要什么，我大概能想象出别人快速弹开的动作，就像遇险。我无法倾诉，假如没有人询问我，但过分好奇也会被视为过度入侵而判死刑。然后想起艺人的一句，说不定别人也在忍受你啊，以为你你好搞啊。

## `skill/sun/noise/96.mcfunction`

- L1 `title`（生成） — @贴吧用户_G47eteb 我在一个奇妙的冬天想起了一个闪耀的夏天，那也是我第一次知道“喜欢”这个词
- L2 `title`（生成） — 这里热的像地狱不是吗，詹姆斯？对我来说，生活一直就是这样。
- L3 `title`（生成） — 是这样吗~？
- L4 `tellraw`（生成） — 嗷嗷哭😭～！嗷嗷哭😭～！我什么都没干😡，是你嗷嗷哭😭，非要让我哭😭！我什么都没做错😡！唯一做错的就是我不喜欢你🤮！都是你逼我的🤬！都是你逼我谈恋爱的都是你逼我结婚的👿！是我不谈恋爱你就一哭二闹三上吊的😩！我实在是舍不得😫！我也没想过要跟你过一辈子😖！后来是你逼着我说😱，天天跟我说要小孩😨！要小孩😰！明明你之前说你不想结婚🤯！不想要小孩的😫！怎么又结婚了😱！怎么又要小孩了😨！你有完没完啊🤬！

## `skill/sun/noise/97.mcfunction`

- L1 `title`（生成） — 真正严肃的反二问题只有一个，那便是魔怔 m人为什么不在复制粘贴吧复制粘贴，而是偏偏要在反二次元吧？
- L2 `title`（生成） — 但在秒懂百科上位，即大魔怔时代开启之后，复制粘贴这一行为诞生出了前所未有的生命力——反抗。
- L3 `title`（生成） — 在以前，复制粘贴是会被吧务禁言的，是会被秒懂百科开盒的，很多雅士不满秒懂百科的统治，但他们没有esu能力，也没有什么内部关系，更没有什么权力，他们没法正面和秒懂百科对抗。
- L4 `tellraw`（生成） — 本人女，中专（不要嘲笑我呀qwq），班里有个“二次元”，其实就是经典米玩家，上次我坐角落里看安安静静的打崩铁每周的模拟宇宙，声音都开的很小，他过来看见了上来就是一句“我嘞个崩铁啊”，我当时没理他，打完了就进库社区看看我的鸣潮体力现在有多少，他不知道为什么又看到了，又来一句“我嘞个鸣潮啊”，我依旧没理他，直到他打开他的手机给我看他的米家四件套和一个鸣潮之后我就再也蚌埠住了 m m m就“嗯嗯嗯嗯”的敷衍过去祈祷他快点离开我旁边

## `skill/sun/noise/98.mcfunction`

- L1 `title`（生成） — 你要去往何方？不能 来爱妾身吗？
- L2 `title`（生成） — 昨天跟妹子见面，她直接问我：“你最喜欢哪个东方角色呀？”
- L3 `title`（生成） — 我心中一紧，有些慌不择路：“就，就还行的一个角色。”
- L4 `tellraw`（生成） — 你要去往何方？不能 来爱妾身吗？你要去往何方？不能 来爱妾身吗？你要去往何方？不能 来爱妾身吗？你要去往何方？不能 来爱妾身吗？你要去往何方？不能 来爱妾身吗？女生眼神中流露出一点兴趣，又问：“看你玩过东方风神录耶，所以你喜欢东风谷早苗？”

## `skill/sun/noise/99.mcfunction`

- L1 `title`（生成） — 我连忙低声解释：“不是。”“有点时候bomb不够用只能摆烂”，“所以是博丽灵梦吗？那也还行呀？”女生兴致勃勃。
- L2 `title`（生成） — 也不是，我......”坐立不安的我不敢抬头，与地面垂直的脚尖恨不得把地板凿穿。“难道是芙兰朵露？那确实有点不好开口......”女生表情讶异。这个年代，喜欢芙兰朵露的玩家越来越常见了，他们大多只会无脑粉二小姐，大脑已经停止转动了，挺可怜的。
- L3 `title`（生成） — 感受到她向我投来的关切目光，我的身体像筛糠一般猛烈颤抖，我感到脸颊发烫，头晕目眩。汗流浃背的我死死按住哆嗦个不停的双腿，咬紧牙关，使出最后的力气从嗓子里挤出来几个字：“也，也不是！”⁡这声音尽管细弱蚊游，宛如一根针掉在嘈杂的舞池中，但我敢保证这已经是此时的我能喊出的最大音量了。
- L4 `tellraw`（生成） — 有没有那种由墨西哥人经营，商标是两只鸡，店主和善高素质，厨房卫生的炸鸡店推荐？”

## `skill/sun/noise_pick.mcfunction`

- L2 `title` — 

## `skill/sun/pickup.mcfunction`

- L5 `title` — 换弹冷却中

## `skill/sun/refill.mcfunction`

- L8 `title` — 日冕物质抛射：换弹完成 3 支箭

## `skill/sun/refill_give_flare.mcfunction`

- L3 `title` — 太阳耀斑已就绪

## `skill/sun/refill_give_spot.mcfunction`

- L3 `title` — 太阳黑子已就绪

## `skill/sun/return.mcfunction`

- L6 `tellraw` — 太阳的弓已归还

## `skill/sun/spot_cast.mcfunction`

- L6 `title` — 太阳黑子冷却中

## `skill/sun/spot_fire.mcfunction`

- L9 `tellraw` — 太阳黑子
- L12 `title` — 太阳黑子：40 秒冷却

## `skill/sun/spot_hit.mcfunction`

- L4 `title` — 太阳黑子：失明 10 秒

## `skill/sun/steal.mcfunction`

- L4 `title` — 这把弓不属于你，已没收
- L7 `tellraw` — 捡走了太阳的弓，30 秒后归还

## `skill/tainted_archer/core_fire.mcfunction`

- L12 `title` — 熔火核心：个炮台进入熔火形态（30 秒）

## `skill/tainted_archer/give_token_core.mcfunction`

- L1 `item-name` — 熔火核心

## `skill/tainted_archer/give_token_turret.mcfunction`

- L1 `item-name` — 炮台

## `skill/tainted_archer/refill_bow.mcfunction`

- L8 `title` — 换弹完成：4 支箭

## `skill/tainted_archer/refill_core.mcfunction`

- L6 `title` — 熔火核心已就绪

## `skill/tainted_archer/refill_turret.mcfunction`

- L6 `title` — 炮台令牌 +1

## `skill/tainted_archer/return_bow.mcfunction`

- L6 `tellraw` — 里·弓箭手的弓已归还

## `skill/tainted_archer/steal_bow.mcfunction`

- L4 `title` — 这把弓不属于你，已没收
- L7 `tellraw` — 捡走了里·弓箭手的弓，30 秒后归还

## `skill/tainted_archer/turret_fire.mcfunction`

- L31 `title` — 炮台已部署（存在上限 3）

## `skill/tainted_bomber/refill_big.mcfunction`

- L6 `title` — 补给：大炸弹 +1

## `skill/tainted_bomber/refill_nuke.mcfunction`

- L6 `title` — 补给：核弹 +1

## `skill/tainted_bomber/refill_track.mcfunction`

- L6 `title` — 补给：跟踪炸弹 +1

## `skill/tainted_enchanter/cast.mcfunction`

- L4 `title` — 赌场已经开着了
- L7 `title` — 坐杀博徒冷却中：刻

## `skill/tainted_enchanter/end.mcfunction`

- L1 `tellraw` — 坐杀博徒 · 收束

## `skill/tainted_enchanter/fx/fx_a_13.mcfunction`

- L2 `title` — ★★★ 开 奖 ★★★

## `skill/tainted_enchanter/fx/fx_a_5.mcfunction`

- L2 `title` — 抽卡中

## `skill/tainted_enchanter/fx/fx_b_10.mcfunction`

- L2 `title` — 水 晶 共 鸣

## `skill/tainted_enchanter/fx/fx_b_5.mcfunction`

- L2 `title` — 

## `skill/tainted_enchanter/fx/fx_c_11.mcfunction`

- L2 `title` — 锁 定

## `skill/tainted_enchanter/fx/fx_c_5.mcfunction`

- L2 `title` — SCANNING

## `skill/tainted_enchanter/fx/fx_d_14.mcfunction`

- L2 `title` — 大 当 ？！

## `skill/tainted_enchanter/fx/fx_d_6.mcfunction`

- L2 `title` — 下 注…

## `skill/tainted_enchanter/give_eggs.mcfunction`

- L2 `item-lore/item-name` — 单抽右键：受 3 点伤害抽一次与十连共享 1 秒冷却
- L3 `item-lore/item-name` — 十连右键：受 20 点伤害连抽十次与单抽共享 10 秒冷却

## `skill/tainted_enchanter/hud_show.mcfunction`

- L183 `bossbar` — 抽卡保底
- L184 `bossbar` — 抽卡保底
- L185 `bossbar` — 抽卡保底
- L186 `bossbar` — 抽卡保底
- L187 `bossbar` — 抽卡保底
- L188 `bossbar` — 抽卡保底
- L189 `bossbar` — 抽卡保底
- L190 `bossbar` — 抽卡保底

## `skill/tainted_enchanter/name_refresh.mcfunction`

- L2 `bossbar`（生成） — 剑 · 附魔等级 0
- L3 `bossbar`（生成） — 护甲 · 附魔等级 0
- L4 `bossbar`（生成） — 剑 · 附魔等级 1
- L5 `bossbar`（生成） — 护甲 · 附魔等级 1
- L6 `bossbar`（生成） — 剑 · 附魔等级 2
- L7 `bossbar`（生成） — 护甲 · 附魔等级 2
- L8 `bossbar`（生成） — 剑 · 附魔等级 3
- L9 `bossbar`（生成） — 护甲 · 附魔等级 3
- L10 `bossbar`（生成） — 剑 · 附魔等级 4
- L11 `bossbar`（生成） — 护甲 · 附魔等级 4
- L12 `bossbar`（生成） — 剑 · 附魔等级 5
- L13 `bossbar`（生成） — 护甲 · 附魔等级 5
- L14 `bossbar`（生成） — 剑 · 附魔等级 6
- L15 `bossbar`（生成） — 护甲 · 附魔等级 6
- L16 `bossbar`（生成） — 剑 · 附魔等级 7
- L17 `bossbar`（生成） — 护甲 · 附魔等级 7
- L18 `bossbar`（生成） — 剑 · 附魔等级 8
- L19 `bossbar`（生成） — 护甲 · 附魔等级 8
- L20 `bossbar`（生成） — 剑 · 附魔等级 9
- L21 `bossbar`（生成） — 护甲 · 附魔等级 9
- L22 `bossbar`（生成） — 剑 · 附魔等级 10
- L23 `bossbar`（生成） — 护甲 · 附魔等级 10
- L24 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L25 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L26 `bossbar`（生成） — 剑 · 附魔等级 0
- L27 `bossbar`（生成） — 护甲 · 附魔等级 0
- L28 `bossbar`（生成） — 剑 · 附魔等级 1
- L29 `bossbar`（生成） — 护甲 · 附魔等级 1
- L30 `bossbar`（生成） — 剑 · 附魔等级 2
- L31 `bossbar`（生成） — 护甲 · 附魔等级 2
- L32 `bossbar`（生成） — 剑 · 附魔等级 3
- L33 `bossbar`（生成） — 护甲 · 附魔等级 3
- L34 `bossbar`（生成） — 剑 · 附魔等级 4
- L35 `bossbar`（生成） — 护甲 · 附魔等级 4
- L36 `bossbar`（生成） — 剑 · 附魔等级 5
- L37 `bossbar`（生成） — 护甲 · 附魔等级 5
- L38 `bossbar`（生成） — 剑 · 附魔等级 6
- L39 `bossbar`（生成） — 护甲 · 附魔等级 6
- L40 `bossbar`（生成） — 剑 · 附魔等级 7
- L41 `bossbar`（生成） — 护甲 · 附魔等级 7
- L42 `bossbar`（生成） — 剑 · 附魔等级 8
- L43 `bossbar`（生成） — 护甲 · 附魔等级 8
- L44 `bossbar`（生成） — 剑 · 附魔等级 9
- L45 `bossbar`（生成） — 护甲 · 附魔等级 9
- L46 `bossbar`（生成） — 剑 · 附魔等级 10
- L47 `bossbar`（生成） — 护甲 · 附魔等级 10
- L48 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L49 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L50 `bossbar`（生成） — 剑 · 附魔等级 0
- L51 `bossbar`（生成） — 护甲 · 附魔等级 0
- L52 `bossbar`（生成） — 剑 · 附魔等级 1
- L53 `bossbar`（生成） — 护甲 · 附魔等级 1
- L54 `bossbar`（生成） — 剑 · 附魔等级 2
- L55 `bossbar`（生成） — 护甲 · 附魔等级 2
- L56 `bossbar`（生成） — 剑 · 附魔等级 3
- L57 `bossbar`（生成） — 护甲 · 附魔等级 3
- L58 `bossbar`（生成） — 剑 · 附魔等级 4
- L59 `bossbar`（生成） — 护甲 · 附魔等级 4
- L60 `bossbar`（生成） — 剑 · 附魔等级 5
- L61 `bossbar`（生成） — 护甲 · 附魔等级 5
- L62 `bossbar`（生成） — 剑 · 附魔等级 6
- L63 `bossbar`（生成） — 护甲 · 附魔等级 6
- L64 `bossbar`（生成） — 剑 · 附魔等级 7
- L65 `bossbar`（生成） — 护甲 · 附魔等级 7
- L66 `bossbar`（生成） — 剑 · 附魔等级 8
- L67 `bossbar`（生成） — 护甲 · 附魔等级 8
- L68 `bossbar`（生成） — 剑 · 附魔等级 9
- L69 `bossbar`（生成） — 护甲 · 附魔等级 9
- L70 `bossbar`（生成） — 剑 · 附魔等级 10
- L71 `bossbar`（生成） — 护甲 · 附魔等级 10
- L72 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L73 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L74 `bossbar`（生成） — 剑 · 附魔等级 0
- L75 `bossbar`（生成） — 护甲 · 附魔等级 0
- L76 `bossbar`（生成） — 剑 · 附魔等级 1
- L77 `bossbar`（生成） — 护甲 · 附魔等级 1
- L78 `bossbar`（生成） — 剑 · 附魔等级 2
- L79 `bossbar`（生成） — 护甲 · 附魔等级 2
- L80 `bossbar`（生成） — 剑 · 附魔等级 3
- L81 `bossbar`（生成） — 护甲 · 附魔等级 3
- L82 `bossbar`（生成） — 剑 · 附魔等级 4
- L83 `bossbar`（生成） — 护甲 · 附魔等级 4
- L84 `bossbar`（生成） — 剑 · 附魔等级 5
- L85 `bossbar`（生成） — 护甲 · 附魔等级 5
- L86 `bossbar`（生成） — 剑 · 附魔等级 6
- L87 `bossbar`（生成） — 护甲 · 附魔等级 6
- L88 `bossbar`（生成） — 剑 · 附魔等级 7
- L89 `bossbar`（生成） — 护甲 · 附魔等级 7
- L90 `bossbar`（生成） — 剑 · 附魔等级 8
- L91 `bossbar`（生成） — 护甲 · 附魔等级 8
- L92 `bossbar`（生成） — 剑 · 附魔等级 9
- L93 `bossbar`（生成） — 护甲 · 附魔等级 9
- L94 `bossbar`（生成） — 剑 · 附魔等级 10
- L95 `bossbar`（生成） — 护甲 · 附魔等级 10
- L96 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L97 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L98 `bossbar`（生成） — 剑 · 附魔等级 0
- L99 `bossbar`（生成） — 护甲 · 附魔等级 0
- L100 `bossbar`（生成） — 剑 · 附魔等级 1
- L101 `bossbar`（生成） — 护甲 · 附魔等级 1
- L102 `bossbar`（生成） — 剑 · 附魔等级 2
- L103 `bossbar`（生成） — 护甲 · 附魔等级 2
- L104 `bossbar`（生成） — 剑 · 附魔等级 3
- L105 `bossbar`（生成） — 护甲 · 附魔等级 3
- L106 `bossbar`（生成） — 剑 · 附魔等级 4
- L107 `bossbar`（生成） — 护甲 · 附魔等级 4
- L108 `bossbar`（生成） — 剑 · 附魔等级 5
- L109 `bossbar`（生成） — 护甲 · 附魔等级 5
- L110 `bossbar`（生成） — 剑 · 附魔等级 6
- L111 `bossbar`（生成） — 护甲 · 附魔等级 6
- L112 `bossbar`（生成） — 剑 · 附魔等级 7
- L113 `bossbar`（生成） — 护甲 · 附魔等级 7
- L114 `bossbar`（生成） — 剑 · 附魔等级 8
- L115 `bossbar`（生成） — 护甲 · 附魔等级 8
- L116 `bossbar`（生成） — 剑 · 附魔等级 9
- L117 `bossbar`（生成） — 护甲 · 附魔等级 9
- L118 `bossbar`（生成） — 剑 · 附魔等级 10
- L119 `bossbar`（生成） — 护甲 · 附魔等级 10
- L120 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L121 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L122 `bossbar`（生成） — 剑 · 附魔等级 0
- L123 `bossbar`（生成） — 护甲 · 附魔等级 0
- L124 `bossbar`（生成） — 剑 · 附魔等级 1
- L125 `bossbar`（生成） — 护甲 · 附魔等级 1
- L126 `bossbar`（生成） — 剑 · 附魔等级 2
- L127 `bossbar`（生成） — 护甲 · 附魔等级 2
- L128 `bossbar`（生成） — 剑 · 附魔等级 3
- L129 `bossbar`（生成） — 护甲 · 附魔等级 3
- L130 `bossbar`（生成） — 剑 · 附魔等级 4
- L131 `bossbar`（生成） — 护甲 · 附魔等级 4
- L132 `bossbar`（生成） — 剑 · 附魔等级 5
- L133 `bossbar`（生成） — 护甲 · 附魔等级 5
- L134 `bossbar`（生成） — 剑 · 附魔等级 6
- L135 `bossbar`（生成） — 护甲 · 附魔等级 6
- L136 `bossbar`（生成） — 剑 · 附魔等级 7
- L137 `bossbar`（生成） — 护甲 · 附魔等级 7
- L138 `bossbar`（生成） — 剑 · 附魔等级 8
- L139 `bossbar`（生成） — 护甲 · 附魔等级 8
- L140 `bossbar`（生成） — 剑 · 附魔等级 9
- L141 `bossbar`（生成） — 护甲 · 附魔等级 9
- L142 `bossbar`（生成） — 剑 · 附魔等级 10
- L143 `bossbar`（生成） — 护甲 · 附魔等级 10
- L144 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L145 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L146 `bossbar`（生成） — 剑 · 附魔等级 0
- L147 `bossbar`（生成） — 护甲 · 附魔等级 0
- L148 `bossbar`（生成） — 剑 · 附魔等级 1
- L149 `bossbar`（生成） — 护甲 · 附魔等级 1
- L150 `bossbar`（生成） — 剑 · 附魔等级 2
- L151 `bossbar`（生成） — 护甲 · 附魔等级 2
- L152 `bossbar`（生成） — 剑 · 附魔等级 3
- L153 `bossbar`（生成） — 护甲 · 附魔等级 3
- L154 `bossbar`（生成） — 剑 · 附魔等级 4
- L155 `bossbar`（生成） — 护甲 · 附魔等级 4
- L156 `bossbar`（生成） — 剑 · 附魔等级 5
- L157 `bossbar`（生成） — 护甲 · 附魔等级 5
- L158 `bossbar`（生成） — 剑 · 附魔等级 6
- L159 `bossbar`（生成） — 护甲 · 附魔等级 6
- L160 `bossbar`（生成） — 剑 · 附魔等级 7
- L161 `bossbar`（生成） — 护甲 · 附魔等级 7
- L162 `bossbar`（生成） — 剑 · 附魔等级 8
- L163 `bossbar`（生成） — 护甲 · 附魔等级 8
- L164 `bossbar`（生成） — 剑 · 附魔等级 9
- L165 `bossbar`（生成） — 护甲 · 附魔等级 9
- L166 `bossbar`（生成） — 剑 · 附魔等级 10
- L167 `bossbar`（生成） — 护甲 · 附魔等级 10
- L168 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L169 `bossbar`（生成） — 护甲 · 附魔等级 11（满）
- L170 `bossbar`（生成） — 剑 · 附魔等级 0
- L171 `bossbar`（生成） — 护甲 · 附魔等级 0
- L172 `bossbar`（生成） — 剑 · 附魔等级 1
- L173 `bossbar`（生成） — 护甲 · 附魔等级 1
- L174 `bossbar`（生成） — 剑 · 附魔等级 2
- L175 `bossbar`（生成） — 护甲 · 附魔等级 2
- L176 `bossbar`（生成） — 剑 · 附魔等级 3
- L177 `bossbar`（生成） — 护甲 · 附魔等级 3
- L178 `bossbar`（生成） — 剑 · 附魔等级 4
- L179 `bossbar`（生成） — 护甲 · 附魔等级 4
- L180 `bossbar`（生成） — 剑 · 附魔等级 5
- L181 `bossbar`（生成） — 护甲 · 附魔等级 5
- L182 `bossbar`（生成） — 剑 · 附魔等级 6
- L183 `bossbar`（生成） — 护甲 · 附魔等级 6
- L184 `bossbar`（生成） — 剑 · 附魔等级 7
- L185 `bossbar`（生成） — 护甲 · 附魔等级 7
- L186 `bossbar`（生成） — 剑 · 附魔等级 8
- L187 `bossbar`（生成） — 护甲 · 附魔等级 8
- L188 `bossbar`（生成） — 剑 · 附魔等级 9
- L189 `bossbar`（生成） — 护甲 · 附魔等级 9
- L190 `bossbar`（生成） — 剑 · 附魔等级 10
- L191 `bossbar`（生成） — 护甲 · 附魔等级 10
- L192 `bossbar`（生成） — 剑 · 附魔等级 11（满）
- L193 `bossbar`（生成） — 护甲 · 附魔等级 11（满）

## `skill/tainted_enchanter/pity_name_1.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pity_name_2.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pity_name_3.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pity_name_4.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pity_name_5.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pity_name_6.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pity_name_7.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pity_name_8.mcfunction`

- L2 `bossbar`（生成） — 已连抽 0 抽
- L3 `bossbar`（生成） — 已连抽 1 抽
- L4 `bossbar`（生成） — 已连抽 2 抽
- L5 `bossbar`（生成） — 已连抽 3 抽
- L6 `bossbar`（生成） — 已连抽 4 抽
- L7 `bossbar`（生成） — 已连抽 5 抽
- L8 `bossbar`（生成） — 已连抽 6 抽
- L9 `bossbar`（生成） — 已连抽 7 抽
- L10 `bossbar`（生成） — 已连抽 8 抽
- L11 `bossbar`（生成） — 已连抽 9 抽
- L12 `bossbar`（生成） — 已连抽 10 抽
- L13 `bossbar`（生成） — 已连抽 11 抽
- L14 `bossbar`（生成） — 已连抽 12 抽
- L15 `bossbar`（生成） — 已连抽 13 抽
- L16 `bossbar`（生成） — 已连抽 14 抽
- L17 `bossbar`（生成） — 已连抽 15 抽
- L18 `bossbar`（生成） — 已连抽 16 抽
- L19 `bossbar`（生成） — 已连抽 17 抽
- L20 `bossbar`（生成） — 已连抽 18 抽
- L21 `bossbar`（生成） — 已连抽 19 抽
- L22 `bossbar`（生成） — 已连抽 20 抽
- L23 `bossbar`（生成） — 已连抽 21 抽
- L24 `bossbar`（生成） — 已连抽 22 抽
- L25 `bossbar`（生成） — 已连抽 23 抽
- L26 `bossbar`（生成） — 已连抽 24 抽
- L27 `bossbar`（生成） — 已连抽 25 抽
- L28 `bossbar`（生成） — 已连抽 26 抽
- L29 `bossbar`（生成） — 已连抽 27 抽
- L30 `bossbar`（生成） — 已连抽 28 抽
- L31 `bossbar`（生成） — 已连抽 29 抽
- L32 `bossbar`（生成） — 已连抽 30 抽
- L33 `bossbar`（生成） — 已连抽 31 抽
- L34 `bossbar`（生成） — 已连抽 32 抽
- L35 `bossbar`（生成） — 已连抽 33 抽
- L36 `bossbar`（生成） — 已连抽 34 抽
- L37 `bossbar`（生成） — 已连抽 35 抽
- L38 `bossbar`（生成） — 已连抽 36 抽
- L39 `bossbar`（生成） — 已连抽 37 抽
- L40 `bossbar`（生成） — 已连抽 38 抽
- L41 `bossbar`（生成） — 已连抽 39 抽
- L42 `bossbar`（生成） — 已连抽 40 抽
- L43 `bossbar`（生成） — 已连抽 41 抽
- L44 `bossbar`（生成） — 已连抽 42 抽
- L45 `bossbar`（生成） — 已连抽 43 抽
- L46 `bossbar`（生成） — 已连抽 44 抽
- L47 `bossbar`（生成） — 已连抽 45 抽
- L48 `bossbar`（生成） — 已连抽 46 抽
- L49 `bossbar`（生成） — 已连抽 47 抽
- L50 `bossbar`（生成） — 已连抽 48 抽
- L51 `bossbar`（生成） — 已连抽 49 抽
- L52 `bossbar`（生成） — 已连抽 50 抽
- L53 `bossbar`（生成） — 已连抽 51 抽
- L54 `bossbar`（生成） — 已连抽 52 抽
- L55 `bossbar`（生成） — 已连抽 53 抽
- L56 `bossbar`（生成） — 已连抽 54 抽
- L57 `bossbar`（生成） — 已连抽 55 抽
- L58 `bossbar`（生成） — 已连抽 56 抽
- L59 `bossbar`（生成） — 已连抽 57 抽
- L60 `bossbar`（生成） — 已连抽 58 抽
- L61 `bossbar`（生成） — 已连抽 59 抽
- L62 `bossbar`（生成） — 已连抽 60 抽
- L63 `bossbar`（生成） — 已连抽 61 抽
- L64 `bossbar`（生成） — 已连抽 62 抽
- L65 `bossbar`（生成） — 已连抽 63 抽
- L66 `bossbar`（生成） — 已连抽 64 抽
- L67 `bossbar`（生成） — 已连抽 65 抽
- L68 `bossbar`（生成） — 已连抽 66 抽
- L69 `bossbar`（生成） — 已连抽 67 抽
- L70 `bossbar`（生成） — 已连抽 68 抽
- L71 `bossbar`（生成） — 已连抽 69 抽
- L72 `bossbar`（生成） — 已连抽 70 抽
- L73 `bossbar`（生成） — 已连抽 71 抽
- L74 `bossbar`（生成） — 已连抽 72 抽
- L75 `bossbar`（生成） — 已连抽 73 抽
- L76 `bossbar`（生成） — 已连抽 74 抽
- L77 `bossbar`（生成） — 已连抽 75 抽
- L78 `bossbar`（生成） — 已连抽 76 抽
- L79 `bossbar`（生成） — 已连抽 77 抽
- L80 `bossbar`（生成） — 已连抽 78 抽
- L81 `bossbar`（生成） — 已连抽 79 抽
- L82 `bossbar`（生成） — 已连抽 80 抽
- L83 `bossbar`（生成） — 已连抽 81 抽
- L84 `bossbar`（生成） — 已连抽 82 抽
- L85 `bossbar`（生成） — 已连抽 83 抽
- L86 `bossbar`（生成） — 已连抽 84 抽
- L87 `bossbar`（生成） — 已连抽 85 抽
- L88 `bossbar`（生成） — 已连抽 86 抽
- L89 `bossbar`（生成） — 已连抽 87 抽
- L90 `bossbar`（生成） — 已连抽 88 抽
- L91 `bossbar`（生成） — 已连抽 89 抽
- L92 `bossbar`（生成） — 已连抽 90 抽

## `skill/tainted_enchanter/pull_4absorb.mcfunction`

- L3 `title` — ★★ 伤害吸收 20 点（20 秒）

## `skill/tainted_enchanter/pull_4astro.mcfunction`

- L4 `title` — ★★ 召唤宇航员

## `skill/tainted_enchanter/pull_4forester.mcfunction`

- L4 `title` — ★★ 召唤护林员

## `skill/tainted_enchanter/pull_4ghost.mcfunction`

- L4 `title` — ★★ 召唤阴兵

## `skill/tainted_enchanter/pull_4soul.mcfunction`

- L3 `title` — ★★ 随机魂石（看背包）

## `skill/tainted_enchanter/pull_charge.mcfunction`

- L9 `title` — ◆ 蓄力 +0.05 点（剑与甲）
- L12 `title` — ◆ 蓄力 +0.1 点（剑与甲）
- L15 `title` — ◆ 蓄力 +0.15 点（剑与甲）
- L18 `title` — ◆ 蓄力 +0.2 点（剑与甲）

## `skill/tainted_enchanter/pull_jackpot.mcfunction`

- L4 `title` — ★★★ 续时 60 秒
- L6 `title` — ★★★ 坐杀博徒

## `skill/tainted_enchanter/redraw.mcfunction`

- L5 `title` — 赌徒之蛋已使用：下一次领域不消耗冷却

## `skill/tainted_enchanter/start.mcfunction`

- L6 `tellraw` — 领域展开 ・ 坐杀博徒

## `skill/tainted_enchanter/tmp_expire.mcfunction`

- L5 `title` — 临时强化已结束

## `skill/tainted_farmer/rally_do.mcfunction`

- L5 `title` — 召集农民

## `skill/tainted_farmer/rally_refill.mcfunction`

- L4 `item-name` — 召集农民
- L5 `title` — 召集农民已就绪

## `skill/tainted_farmer/rise_summon.mcfunction`

- L18 `tellraw` — 开始一场起义

## `skill/tainted_fisher/blue_cast.mcfunction`

- L11 `title` — 领域展开冷却中
- L12 `title` — 术式顺转·「苍」冷却中

## `skill/tainted_fisher/blue_start.mcfunction`

- L14 `tellraw` — 位相
- L16 `title` — 咏唱中…（1.5 秒）

## `skill/tainted_fisher/cang_release.mcfunction`

- L3 `tellraw` — 术式顺转「苍」
- L16 `title` — 术式顺转·「苍」：冷却 45 秒

## `skill/tainted_fisher/cang_tick.mcfunction`

- L2 `tellraw` — 黄昏
- L4 `tellraw` — 智慧之瞳

## `skill/tainted_fisher/domain_cast.mcfunction`

- L10 `title` — 领域展开冷却中
- L11 `title` — 术式顺转·「苍」冷却中

## `skill/tainted_fisher/domain_end.mcfunction`

- L4 `tellraw` — 无量空渔已收束
- L11 `title` — 无量空渔已收束：虚弱 I + 缓慢 II 60 秒

## `skill/tainted_fisher/domain_open.mcfunction`

- L2 `tellraw` — 无量空渔
- L12 `title` — 领域展开：无量空渔 60 秒

## `skill/tainted_fisher/domain_start.mcfunction`

- L18 `tellraw` — 领域展开
- L20 `title` — 领域展开中…（1 秒）

## `skill/tainted_fisher/give_blue.mcfunction`

- L2 `item-name` — 术式顺转·「苍」

## `skill/tainted_fisher/give_domain.mcfunction`

- L2 `item-name` — 领域展开

## `skill/tainted_fisher/handout.mcfunction`

- L8 `title` — 两个技能已就绪

## `skill/tainted_tamer/restock1.mcfunction`

- L3 `title` — 召唤蛋已补充

## `skill/tainted_tamer/restock2.mcfunction`

- L2 `title` — 魔物召唤蛋已补充

## `skill/tainted_tamer/start_cd1.mcfunction`

- L7 `title` — 召唤完成（35 秒后补充整组）

## `skill/tainted_tamer/start_cd2.mcfunction`

- L8 `title` — 召唤完成（60 秒后补充整组）

## `skill/tamer/auto.mcfunction`

- L9 `title` — 补给：+1 狼蛋

## `skill/tank/cast.mcfunction`

- L5 `title` — 举盾冷却中

## `skill/tank/expire.mcfunction`

- L5 `title` — 护盾已消失

## `skill/tank/fire.mcfunction`

- L10 `title` — 举盾：获得 15 秒护盾

## `skill/tank/give_egg.mcfunction`

- L2 `item-name` — 举盾举盾

## `skill/tank/handout.mcfunction`

- L6 `title` — 举盾已就绪

## `skill/venus/arm_cast.mcfunction`

- L7 `title` — 武装模块冷却中

## `skill/venus/arm_fire.mcfunction`

- L10 `title` — 武装模块：20 秒
- L12 `title` — 舔狗不在身边

## `skill/venus/bomb_cast.mcfunction`

- L7 `title` — 自爆模块冷却中

## `skill/venus/bomb_fire.mcfunction`

- L13 `title` — 自爆模块：舔狗 30 秒后复活
- L15 `title` — 舔狗不在身边

## `skill/venus/chill_cast.mcfunction`

- L8 `title` — 制冷模块冷却中

## `skill/venus/chill_fire.mcfunction`

- L10 `title` — 制冷模块：冷气 10 秒
- L12 `title` — 舔狗不在身边

## `skill/venus/dog_respawn.mcfunction`

- L6 `title` — 舔狗已复活

## `skill/venus/give_arm.mcfunction`

- L1 `item-name` — 武装模块
- L2 `title` — 武装模块已就绪

## `skill/venus/give_bomb.mcfunction`

- L1 `item-name` — 自爆模块
- L2 `title` — 自爆模块已就绪

## `skill/venus/give_chill.mcfunction`

- L1 `item-name` — 制冷模块
- L2 `title` — 制冷模块已就绪

## `skill/werewolf/auto.mcfunction`

- L9 `title` — 补给：+1 嗅闻令牌

## `skill/werewolf/feed.mcfunction`

- L5 `title` — 猎杀：+5 饱食 +10 饱和，10 秒力量 I

## `skill/werewolf/fire.mcfunction`

- L8 `title` — 嗅闻：5 秒速度 I，猎物全体发光

## `skill/werewolf/give_egg.mcfunction`

- L2 `item-name` — 嗅闻

## `skill/zhanshishi/give_boom.mcfunction`

- L2 `item-name` — 爆炸陷阱
- L3 `item-name` — 爆炸陷阱
- L4 `item-name` — 爆炸陷阱
- L5 `item-name` — 爆炸陷阱
- L6 `item-name` — 爆炸陷阱
- L7 `item-name` — 爆炸陷阱

## `skill/zhanshishi/give_float.mcfunction`

- L2 `item-name` — 漂浮陷阱
- L3 `item-name` — 漂浮陷阱
- L4 `item-name` — 漂浮陷阱
- L5 `item-name` — 漂浮陷阱
- L6 `item-name` — 漂浮陷阱
- L7 `item-name` — 漂浮陷阱

## `skill/zhanshishi/give_hook.mcfunction`

- L2 `item-name` — 这是个陷阱！
- L3 `item-name` — 这是个陷阱！
- L4 `item-name` — 这是个陷阱！
- L5 `item-name` — 这是个陷阱！
- L6 `item-name` — 这是个陷阱！
- L7 `item-name` — 这是个陷阱！

## `skill/zhanshishi/give_poison.mcfunction`

- L2 `item-name` — 猛毒陷阱
- L3 `item-name` — 猛毒陷阱
- L4 `item-name` — 猛毒陷阱
- L5 `item-name` — 猛毒陷阱
- L6 `item-name` — 猛毒陷阱
- L7 `item-name` — 猛毒陷阱

## `skill/zhanshishi/give_worm.mcfunction`

- L2 `item-name` — 蠹虫陷阱
- L3 `item-name` — 蠹虫陷阱
- L4 `item-name` — 蠹虫陷阱
- L5 `item-name` — 蠹虫陷阱
- L6 `item-name` — 蠹虫陷阱
- L7 `item-name` — 蠹虫陷阱

## `skill/zhanshishi/refill_float.mcfunction`

- L6 `title` — 补给：漂浮陷阱

## `skill/zhanshishi/refill_hook.mcfunction`

- L14 `title` — 补给：这是个陷阱！

## `skill/zhanshishi/refill_worm.mcfunction`

- L14 `title` — 补给：蠹虫陷阱

## `skill/zhanshishi/trigger_boom.mcfunction`

- L9 `title` — 轰！

## `skill/zhanshishi/trigger_float.mcfunction`

- L9 `title` — 踩中了漂浮陷阱！

## `skill/zhanshishi/trigger_hook.mcfunction`

- L10 `title` — 踩中了绊索陷阱！

## `skill/zhanshishi/trigger_poison.mcfunction`

- L11 `title` — 踩中了猛毒陷阱！

## `skill/zhanshishi/trigger_worm.mcfunction`

- L8 `item-name` — 陷阱虫
- L18 `title` — 踩中了蠹虫陷阱！

## `skill/zhuzhiwu/cizhi_cast.mcfunction`

- L9 `title` — 辞令：攻击 -4 / 攻速 x10 / 护甲 +10 / 韧性 +10（10 秒）

## `skill/zhuzhiwu/give_token.mcfunction`

- L2 `item-lore/item-name` — 辞令右键使用：10 秒 辞令状态

## `skill/zhuzhiwu/refill.mcfunction`

- L6 `title` — 补给：辞令

## `summon/bomber_big.mcfunction`

- L2 `item-name` — 大炸弹

## `summon/bomber_fake.mcfunction`

- L2 `item-name` — 核弹

## `summon/bomber_nuke.mcfunction`

- L2 `item-name` — 核弹

## `summon/bomber_nuke_warn.mcfunction`

- L2 `tellraw` — 核弹将在5秒后爆炸

## `summon/bomber_small.mcfunction`

- L2 `item-name` — 小炸弹

## `summon/bomber_track.mcfunction`

- L2 `item-name` — 跟踪炸弹跟踪炸弹

## `summon/burger_beast.mcfunction`

- L6 `item-name` — 汉堡兽

## `summon/earth_ascend.mcfunction`

- L2 `item-name` — 超凡升天

## `summon/earth_astronaut.mcfunction`

- L2 `item-name` — 宇航员

## `summon/earth_atrain.mcfunction`

- L5 `item-name` — 火车头

## `summon/earth_axe.mcfunction`

- L2 `item-name` — 斧头哥

## `summon/earth_boatman_wet.mcfunction`

- L2 `item-name` — 船夫

## `summon/earth_brick_fire.mcfunction`

- L2 `item-name` — 板砖哥

## `summon/earth_brick_knockback.mcfunction`

- L2 `item-name` — 板砖哥

## `summon/earth_dispenser.mcfunction`

- L2 `item-name` — 发射器

## `summon/earth_disruptor.mcfunction`

- L2 `item-name` — 扰动者

## `summon/earth_dominion.mcfunction`

- L5 `item-name` — 内卫烟火之心

## `summon/earth_explainer.mcfunction`

- L5 `item-name` — 讲解石

## `summon/earth_farmer.mcfunction`

- L2 `item-name` — 农民

## `summon/earth_fisher1.mcfunction`

- L2 `item-name` — 渔夫

## `summon/earth_fisher2.mcfunction`

- L2 `item-name` — 渔夫

## `summon/earth_forester.mcfunction`

- L2 `item-name` — 护林员

## `summon/earth_gatherer.mcfunction`

- L7 `item-name` — 集合者

## `summon/earth_ghost_minion.mcfunction`

- L2 `item-name` — 阴兵

## `summon/earth_grass.mcfunction`

- L2 `item-name` — 可疑草丛

## `summon/earth_grass_pop.mcfunction`

- L4 `item-name` — 小僵尸
- L5 `item-name` — 小僵尸

## `summon/earth_hacker.mcfunction`

- L2 `item-name` — 黑客

## `summon/earth_hacker_death.mcfunction`

- L3 `tellraw` — 低调的黑客有多可怕

## `summon/earth_hydrator.mcfunction`

- L5 `item-name` — 佩

## `summon/earth_ilsacul.mcfunction`

- L2 `item-name` — iLsacuL

## `summon/earth_leaker.mcfunction`

- L5 `item-name` — 安德烈·尼古拉耶维奇·索科洛夫
- L6 `item-name` — 叶卡捷琳娜·德米特里耶夫娜·库兹涅佐娃
- L7 `item-name` — 伊戈尔·谢尔盖耶维奇·波波夫

## `summon/earth_mercury.mcfunction`

- L2 `item-name` — 水星

## `summon/earth_minecart.mcfunction`

- L9 `item-name` — 矿车矿车

## `summon/earth_minecart_plain.mcfunction`

- L6 `item-name` — 矿车矿车

## `summon/earth_qin.mcfunction`

- L2 `item-name` — 秦始皇

## `summon/earth_retainer.mcfunction`

- L2 `item-name` — 随从

## `summon/earth_sheep.mcfunction`

- L2 `item-name` — Sheepass

## `summon/earth_skater.mcfunction`

- L6 `item-name` — 滑冰者蓝色的生鱼

## `summon/earth_stone.mcfunction`

- L2 `item-name` — MC石头

## `summon/earth_target.mcfunction`

- L2 `item-name` — 靶子

## `summon/earth_threshold.mcfunction`

- L4 `item-name` — 门槛哥

## `summon/earth_tracker_bomb.mcfunction`

- L5 `item-name` — 跟踪炸弹

## `summon/earth_turret.mcfunction`

- L2 `item-name` — 炮台

## `summon/ghost_minion.mcfunction`

- L2 `item-name` — 阴兵

## `summon/ghost_minion_pair.mcfunction`

- L29 `title` — 阴兵已现（20 秒）

## `summon/li_pig_copy.mcfunction`

- L2 `item-name` — iLsacuL
- L3 `item-name` — iLsacuL

## `summon/pluto_parrot.mcfunction`

- L2 `item-name` — 冥王星

## `summon/soul_farm_leader.mcfunction`

- L2 `item-name` — 农民起义领袖

## `summon/tainted_farmer_leader.mcfunction`

- L2 `item-name` — 农民起义领袖

## `summon/tainted_farmer_stone.mcfunction`

- L2 `item-name` — 农民

## `summon/tainted_farmer_wood.mcfunction`

- L2 `item-name` — 农民

## `summon/tainted_tamer_blaze.mcfunction`

- L2 `item-name` — 

## `summon/tainted_tamer_vex.mcfunction`

- L2 `item-name` — 

## `summon/tainted_tamer_vindicator.mcfunction`

- L2 `item-name` — 

## `summon/tainted_tamer_witch.mcfunction`

- L2 `item-name` — 

## `summon/trap_worm.mcfunction`

- L2 `item-name` — 陷阱虫

## `summon/turret.mcfunction`

- L1 `item-name` — 炮台

## `summon/venus_dog.mcfunction`

- L2 `item-name` — 舔狗

## `summon/zombie_iron_armor.mcfunction`

- L2 `item-name` — 铁套僵尸

## `summon/zombie_iron_helmet.mcfunction`

- L4 `item-name` — 铁头盔僵尸

## `tick/life.mcfunction`

- L7 `title` — 手炮换弹已就绪
