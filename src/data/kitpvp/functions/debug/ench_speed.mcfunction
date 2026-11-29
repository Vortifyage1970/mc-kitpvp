# 攻速档自测：把一把金剑放进主手，连打 3 层攻速（1.6 → 2.2）
# 跑完看两件事：① 剑提示里的攻击速度是不是 2.2；② 挥剑是不是明显变快
item replace entity @s weapon.mainhand with minecraft:golden_sword{Unbreakable:1b,KitEnch:1b}
function kitpvp:skill/enchanter/apply_sword_speed
function kitpvp:skill/enchanter/apply_sword_speed
function kitpvp:skill/enchanter/apply_sword_speed
tellraw @s [{"text":"[自测] 攻速层数 ","color":"yellow"},{"score":{"name":"@s","objective":"kitpvp.ench_aspd"}},{"text":"（期望 3 层，剑上应显示 2.2）","color":"gray"}]
