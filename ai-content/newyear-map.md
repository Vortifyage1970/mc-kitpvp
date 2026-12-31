# 限时地图 · 牛年（newyear，id 17，slot 10）

> 2026-12-31 加的限时图，**随时可以整块删掉**。下面是删除步骤。

## 位置

| 项 | 值 |
|---|---|
| 模板原点 | `3000 64 3000`（四块 48³：1=(0,0) 2=(+48,0) 3=(0,+48) 4=(+48,+48)） |
| 实际占地 | X 3000–3075，Z 3000–3064（76×65） |
| 清场盒（maps.csv） | x=2998, z=2998, dx=99, dz=99 |
| 出生点 | 9 个，脚底 y=67 或 69 |

## 空气墙

四面各一圈 `minecraft:barrier`，本地 y=0–27（世界 y=64–91），只填原本是空气的格子，不覆盖建筑。
边界：本地 x=0 / x=75 / z=0 / z=64。

## 整块删除（限时到期时）

1. 删 `tools/maps.csv` 里 `17,newyear,...` 这一行
2. 删目录 `src/data/kitpvp/functions/map/newyear/`
3. 删 `src/data/kitpvp/functions/map/select_newyear.mcfunction`
4. 删 `src/data/kitpvp/structures/newyear1..4.nbt` 与 `map_sources/newyear1..4.nbt`
5. 删 `map/select_menu.mcfunction` 里 `[ 限时·牛年地图 ]` 那一行
6. 依次跑 `python tools/map_registry.py --write` 和 `python tools check`
7. 世界里的方块可以不管；要彻底清就在服里 forceload 后
   `/fill 2998 60 2998 3096 100 3096 air`

`check.py` 会在地图菜单与随机池对不上时直接报错，漏删任何一步都拦得住。
