# KitProfile · 个性化存档

Paper 1.20.1 / Java 17。使用服务器自带的 SQLite JDBC。按 UUID 保存到插件目录的 profiles.db。停服备份此文件和 config.yml，移除 jar 即可停用。音乐盒继续由 MusicBox 和 LuckPerms 管理。

正式目录见 config.yml。以下只是新增条目的片段，请合并到相应键下，保留原目录。

```yaml
items: [skin.puppeteer.soul_binder, title.puppet_master, effect.soul_orbit]
names:
  skin:
    puppeteer:
      soul_binder: 傀儡师 · 引魂人
  title:
    puppet_master: 幕后之人
  effect:
    soul_orbit: 游魂环绕
achievements:
  three_returns:
    name: 谢幕之后
    description: 单局触发三次傀儡复活
    event: puppet_revive
    scope: round
    target: 3
    rewards: [skin.puppeteer.soul_binder, title.puppet_master, effect.soul_orbit]
```

玩家从大厅或 `/personal` 进入。列表按 items 顺序排列，每页六项。未解锁物品会链接到对应成就。没有成就来源时可以按 names 的层次写 hints，默认显示「活动赠送」。称号显示于聊天、Tab 和胜利消息。皮肤按 kits 和 trims 配置套用。大厅特效在大厅冒险模式显示。可独立隐藏他人的特效。线上编辑 plugins/KitProfile/config.yml，更新 jar 不覆盖它。

物品和成就 ID 保持稳定。每个职业独立选择一款皮肤，全局各选一个称号和大厅特效。下架物品后读取装备会自动过滤。修改条件建议使用新成就 ID。已有解锁永久保留。

## 管理命令

控制台或 kitprofile.admin 可用，P 换成在线玩家名或 UUID。

- `/kitprofile show P` 查询解锁来源、装备、进度。
- `/kitprofile grant P title.puppet_master` 手动赠送，`revoke` 只撤回手动来源。
- `/kitprofile equip P skin.puppeteer.soul_binder` 需要已解锁。
- `/kitprofile clear P skin.puppeteer` 恢复默认，其他槽位为 title 和 effect。

## 接入与维护

- 新增成就使用 a、b、p 开头的 ID，分别归入综合、职业、竞技场。命令奖励用 reward_name 指定展示名。commands 以控制台权限执行，仅放可信指令。
- 事件由 Paper 在 profile/ 下的隐藏进度授予时即时处理，不要再额外执行同名管理命令。正式开局 begin，单命结束 life，个人结算先发事件再 end。仅真实扣命重置单命进度。
- /kitprofile progress P 成就ID 数量 可校准进度。首次达到阈值时发奖，降低进度不回收已有奖励。
- /kitprofile apply P 重新应用外观。按装备变化和给装事件刷新，无全服轮询。
- 麦当劳头使用 [Minecraft Heads #6762](https://www.minecraft-heads.com/custom-heads/head/6762-mcdonalds) 的固定 textures 属性。可在 textures 下按头饰名配置 Base64 覆盖值。客户端首次加载仍需访问 textures.minecraft.net。头饰只发送装备显示包，不占实际头盔槽。
- 竞技场使用外置包时请用最新版 tools/arena_editor.py 导出，防止旧 win 和 finish 函数遮盖成就。

## 0.3 本地候选版

- `/personal records` 查看单人和组队的最远到达波次、最快通关时间以及对应职业。用时从入场算起，包含波间休息。重置、中途退出不提交成绩。历史通关不补造用时。
- 星尘按九个星象职业的参赛情况收集，丰收按农夫及里·农夫实际耕地累计。两项从新版开始记录。麦旋风、老登、百鬼夜行和无人之境可读取旧的成就或胜场数据。
- 战报的伤害和杀敌数取自原版统计差值，悬浮提示说明局限。额外显示有明确主人绑定的召唤物补刀，不能与原版击杀简单相加。没有绑定的环境伤害、持续伤害和间接爆炸不推断主人。
- 竞技场外置包需与新版主包和插件一起升级。使用最新一份 waves.json 重新导出，避免外置包中旧 start_go 和 lose 覆盖再战、清场和记录。仅限正式开局、战败和通关触发记录。再战仅上局单人且当前无其他人排队时自动开场。
- 先停服备份插件、数据库、数据包和外置关卡。回退时恢复旧插件与两份包，原有配置和数据库可保留。新增表 arena_records、stars、harvest 不影响 0.2 的读取。

## 0.3.1

「无人之境」在主大厅冒险模式下赋予抗性提升 V 和免击退。切换特效、离开大厅或进入对局会撤销加成。击退抗性使用独立的临时修饰符。隐藏他人的特效仅影响粒子显示。
