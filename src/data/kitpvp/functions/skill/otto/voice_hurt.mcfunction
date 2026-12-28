scoreboard players set @s kitpvp.ot_hurt 0
scoreboard players set #pool_size kitpvp.game 100
function kitpvp:util/random_index
execute if score #rng kitpvp.game matches 0..6 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：你为什么说话这么带有攻击性啊？我觉得人与人之间的交流应该友善一点吧"}]
execute if score #rng kitpvp.game matches 30..35 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：队友呢队友呢救一下啊！"}]
execute if score #rng kitpvp.game matches 70..77 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：啊！！！救命啊！！！救命啊！！！"}]
execute if score #rng kitpvp.game matches 90..94 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：他爹急一回不行吗？咋的不让急？"}]
execute if score #rng kitpvp.game matches 99 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：上路被三人越塔，打野不在我怎么去，你告诉我？上路被三人越塔我都能保得住他吗？如果盲僧在的话我为什么不在？你告诉我，昂？盲僧都没有在为什么我要去......为...盲僧都不在你告诉我为什么我要去啊？啊？他被打野先越塔然后中单赶过去了，盲僧不在我为什么要去啊？啊？你...你告诉我，来，盲僧不在我为什么要去？你...来，我给你房管，你给我说话，来，这个叫尊尼获加的这个臭寄吧杠精你给我说话，来，你今天要说不明白你妈明天就被车创死。你懂不懂？你妈，我就看不惯你这种低分狗在这抬杠呢。打野都没有反蹲到上路我怎么...我怎么保他？啊？cnm打野不在上路我怎么保他？不是急眼了你能说明白你就行，行不行？不...狗东西你什么都说不明白你在这穷抬杠有什么意义吗？你告诉我？"}]
