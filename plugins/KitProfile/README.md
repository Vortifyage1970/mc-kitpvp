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

玩家从大厅或 `/personal` 进入。列表按 items 顺序排列，每页六项。未解锁物品会链接到对应成就。没有成就来源时可以按 names 的层次写 hints，默认显示「活动赠送」。称号显示于聊天、Tab 和胜利消息。皮肤按 kits 和 trims 配置套用。大厅特效仅保留选择接口。线上编辑 plugins/KitProfile/config.yml，更新 jar 不覆盖它。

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
