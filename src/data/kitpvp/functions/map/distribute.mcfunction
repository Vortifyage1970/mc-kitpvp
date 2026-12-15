# 按 #global kitpvp.map 分发到各图的 distribute
tag @a[tag=kitpvp.selected] remove kitpvp.spawn_assigned

# 出生点锚点跟着本局重建：先清掉上一局的，否则重生兜底会把人送回旧地图的坐标（见 04 §十一）
kill @e[tag=kitpvp.spawn_anchor]

function kitpvp:map/dispatch_distribute
