execute store result score #ox mapart run data get entity @s Pos[0]
execute store result score #oy mapart run data get entity @s Pos[1]
execute store result score #oz mapart run data get entity @s Pos[2]
# sejajarkan ke grid map: pojok barat laut di koordinat -64 + 128k
scoreboard players operation #t mapart = #ox mapart
scoreboard players add #t mapart 64
scoreboard players operation #t mapart %= #128 mapart
scoreboard players operation #ox mapart -= #t mapart
scoreboard players operation #t mapart = #oz mapart
scoreboard players add #t mapart 64
scoreboard players operation #t mapart %= #128 mapart
scoreboard players operation #oz mapart -= #t mapart
