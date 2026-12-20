# buffer galat berindeks z+1 agar tetangga z-1 dan z+1 selalu ada
scoreboard players operation #t mapart = #z mapart
execute store result storage mapart:arg km int 1 run scoreboard players get #t mapart
scoreboard players add #t mapart 1
execute store result storage mapart:arg k int 1 run scoreboard players get #t mapart
scoreboard players add #t mapart 1
execute store result storage mapart:arg kn int 1 run scoreboard players get #t mapart
function mapart:inti/dither_ambil with storage mapart:arg
scoreboard players operation #L mapart += #eL mapart
scoreboard players operation #A mapart += #eA mapart
scoreboard players operation #B mapart += #eB mapart
scoreboard players operation #L mapart > #0 mapart
scoreboard players operation #L mapart < #10000 mapart
scoreboard players operation #A mapart > #batasA mapart
scoreboard players operation #A mapart < #batasB mapart
scoreboard players operation #B mapart > #batasA mapart
scoreboard players operation #B mapart < #batasB mapart
