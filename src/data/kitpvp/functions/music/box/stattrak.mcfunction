tellraw @a [{"text":"✦ ","color":"light_purple"},{"text":"正在高奏 ","color":"aqua"},{"selector":"@s","color":"gold","bold":true},{"text":" 的MVP凯歌：","color":"aqua"},{"text":"ISOxo - 非人类","color":"light_purple","bold":true,"italic":true},{"text":"（StatTrak™）","color":"gold"},{"text":" ✦","color":"light_purple"}]
execute as @a run function mvpmusic:inhuman/play
scoreboard players add @s kitpvp.mvp_count 1
tellraw @a [{"text":"✦ ","color":"light_purple"},{"text":"职业战争MVP次数：","color":"aqua"},{"score":{"name":"@s","objective":"kitpvp.mvp_count"},"color":"gold","bold":true},{"text":" ✦","color":"light_purple"}]
