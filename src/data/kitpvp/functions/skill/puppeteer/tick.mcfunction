execute if score @s kitpvp.cast4 matches 1.. if entity @s[nbt={SelectedItem:{tag:{soulRod:1b}}}] if score @s kitpvp.souls matches 1.. run function kitpvp:skill/puppeteer/sacrifice
scoreboard players set @s kitpvp.cast4 0
title @s actionbar [{"text": "灵魂贮存 "}, {"score": {"name": "@s", "objective": "kitpvp.souls"}}, {"text": "   傀儡强化 "}, {"score": {"name": "@s", "objective": "kitpvp.boost"}}]
