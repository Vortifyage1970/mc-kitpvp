# 首行必须 revoke，否则同一次击杀不会再次触发
advancement revoke @s only kitpvp:player/assassin_kill
# 只有刺客、且正处在隐匿状态才算「一击脱离」
execute if score @s kitpvp.kit matches 4 if entity @s[tag=kitpvp.assassin_hidden] run advancement grant @s only kitpvp:profile/ev/vanish_kill
