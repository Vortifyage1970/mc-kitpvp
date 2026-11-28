# 弓/弩用了一次：推进快照，若手上是对应类武器就扣一次
scoreboard players operation @s kitpvp.chaos_bow_last = @s kitpvp.chaos_bow_used
execute if data entity @s SelectedItem.tag.ChaosBow run function kitpvp:skill/chaos/use
