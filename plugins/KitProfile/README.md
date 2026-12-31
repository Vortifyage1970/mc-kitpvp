# KitProfile · 个性化存档

Paper 1.20.1 / Java 17。使用服务器自带的 SQLite JDBC。按 UUID 保存到插件目录的 profiles.db。停服备份此文件和 config.yml，移除 jar 即可停用。音乐盒继续由 MusicBox 和 LuckPerms 管理。

默认没有正式奖励。以下仅为测试配置，替换插件目录的 config.yml 后重启。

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

玩家从大厅或 `/personal` 进入。列表按 items 顺序排列，每页六项。未解锁物品会链接到对应成就。没有成就来源时可以按 names 的层次写 hints，默认显示「活动赠送」。菜单只负责存档和选择，实际展示需要另接职业装备、称号和大厅特效逻辑。线上编辑 plugins/KitProfile/config.yml，更新 jar 不覆盖它。

物品和成就 ID 保持稳定。每个职业独立选择一款皮肤，全局各选一个称号和大厅特效。下架物品后读取装备会自动过滤。修改条件建议使用新成就 ID。已有解锁永久保留。

## 管理命令

控制台或 kitprofile.admin 可用，P 换成在线玩家名或 UUID。

- `/kitprofile show P` 查询解锁来源、装备、进度。
- `/kitprofile grant P title.puppet_master` 手动赠送，`revoke` 只撤回手动来源。
- `/kitprofile equip P skin.puppeteer.soul_binder` 需要已解锁。
- `/kitprofile clear P skin.puppeteer` 恢复默认，其他槽位为 title 和 effect。

## 后续接入

仅在正式对局开局为每名参赛者执行一次 `/kitprofile begin P`，重连不要重复调用。机制触发时执行 `/kitprofile event P puppet_revive`。真正扣命时调用 `/kitprofile life P`，傀儡替身不调用。结算事件发完后对所有参赛者调用 `/kitprofile end P`，包括离线 UUID。重置和中止也要调用 end。调试局不发送任何事件。未开始对局会拒收事件。

life 按单命、round 按单局、lifetime 跨局累积。重启后需重新 begin，未完成的单局和单命进度随新局清空。调用在主线程同步写库，仅用于低频事件，避免每刻调用。后续展示层按需读取 Profiles.selected，不修改队伍或装备属性。
