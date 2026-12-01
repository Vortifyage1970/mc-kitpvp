# 领域内自动抽卡：和正常单抽一致（-3 血），每 1 秒一次
scoreboard players set @s kitpvp.li_dom_pull 20
damage @s 3 minecraft:magic
function kitpvp:skill/li_ench/pull
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 1.2
