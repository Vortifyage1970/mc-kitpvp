give @s minecraft:guardian_spawn_egg{KitZeroG:1b,EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"集体失重","color":"gold","italic":false}'}}
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.7 1.5
tellraw @s {"text":"集体失重就绪 · 右键开启 12 秒炮击","color":"gold"}
