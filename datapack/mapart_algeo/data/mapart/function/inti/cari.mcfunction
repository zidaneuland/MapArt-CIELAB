execute store result score #dl mapart run data get storage mapart:kerja p[0].L
execute store result score #da mapart run data get storage mapart:kerja p[0].A
execute store result score #db mapart run data get storage mapart:kerja p[0].B
scoreboard players operation #dl mapart -= #L mapart
scoreboard players operation #dl mapart *= #dl mapart
scoreboard players operation #da mapart -= #A mapart
scoreboard players operation #da mapart *= #da mapart
scoreboard players operation #db mapart -= #B mapart
scoreboard players operation #db mapart *= #db mapart
scoreboard players operation #dl mapart += #da mapart
scoreboard players operation #dl mapart += #db mapart
execute if score #dl mapart < #best mapart run function mapart:inti/catat
data remove storage mapart:kerja p[0]
execute if data storage mapart:kerja p[0] run function mapart:inti/cari
