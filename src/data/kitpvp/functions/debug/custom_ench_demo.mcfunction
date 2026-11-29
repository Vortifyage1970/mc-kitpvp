# 自制附魔试验：给一把金剑挂"迅捷 I"（攻击速度 -0.2）
# 原理：真附魔在 1.20.1 里注册不了，但"剑下方那行蓝色的攻击速度"来自物品自己的
# AttributeModifiers，可以直接写进 NBT —— 提示里的数值会变，挥剑速度也真的变慢。
# 名字只能靠 Lore 那一行冒充（浅紫），游戏不会把它算进附魔列表。
give @s minecraft:golden_sword{display:{Name:'{"text":"迅捷金剑","italic":false,"color":"white"}',Lore:['{"text":"迅捷 I","italic":false,"color":"light_purple"}','{"text":"攻击速度 -0.2","italic":false,"color":"gray"}']},AttributeModifiers:[{AttributeName:"generic.attack_speed",Name:"kitpvp:swift",Amount:-0.2,Operation:0,UUID:[I;1200001,1,1,1],Slot:"mainhand"}],Unbreakable:1b,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}]} 1
tellraw @s {"text":"拿到一把「迅捷金剑」：看物品提示里的攻击速度是 1.4 还是多出一行 -0.2","color":"yellow"}
