# Seek only after play has selected the installed NBS adapter.
execute as @a run function kitpvp:music/rumbling/play
execute if entity @a[tag=nbs_TheRumblin] run function kitpvp:music/rumbling/tail
execute unless entity @a[tag=nbs_TheRumblin] run function kitpvp:skill/soul/mars_legacy_tail
