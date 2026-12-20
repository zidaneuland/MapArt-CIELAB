scoreboard players set #y mapart 0
data modify storage mapart:arg blok set value "minecraft:stone"
scoreboard players operation #t mapart = #ox mapart
scoreboard players operation #t mapart += #x mapart
execute store result storage mapart:arg x int 1 run scoreboard players get #t mapart
execute store result storage mapart:arg y int 1 run scoreboard players get #oy mapart
scoreboard players operation #t mapart = #oz mapart
scoreboard players remove #t mapart 1
execute store result storage mapart:arg z int 1 run scoreboard players get #t mapart
function mapart:inti/pasang with storage mapart:arg
