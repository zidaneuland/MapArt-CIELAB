scoreboard players operation #best mapart = #dl mapart
data modify storage mapart:arg blok set from storage mapart:kerja p[0].blok
execute store result score #s mapart run data get storage mapart:kerja p[0].s
execute store result score #pL mapart run data get storage mapart:kerja p[0].L
execute store result score #pA mapart run data get storage mapart:kerja p[0].A
execute store result score #pB mapart run data get storage mapart:kerja p[0].B
