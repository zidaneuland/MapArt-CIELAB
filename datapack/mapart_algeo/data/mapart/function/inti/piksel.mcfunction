execute if score #z mapart matches 0 run function mapart:inti/patokan

data modify storage mapart:arg r set from storage mapart:kerja px[0][0]
data modify storage mapart:arg g set from storage mapart:kerja px[0][1]
data modify storage mapart:arg b set from storage mapart:kerja px[0][2]
function mapart:inti/ke_lab
execute if score #dither mapart matches 1.. run function mapart:inti/dither_ambil_siap

scoreboard players set #best mapart 2147483647
data modify storage mapart:kerja p set from storage mapart:data pal
function mapart:inti/cari
execute if score #dither mapart matches 1.. run function mapart:inti/dither_sebar_siap

# shade 0/1/2 -> blok lebih rendah/sama/lebih tinggi dari blok di utaranya
scoreboard players operation #y mapart += #s mapart
scoreboard players remove #y mapart 1

scoreboard players operation #t mapart = #ox mapart
scoreboard players operation #t mapart += #x mapart
execute store result storage mapart:arg x int 1 run scoreboard players get #t mapart
scoreboard players operation #t mapart = #oy mapart
scoreboard players operation #t mapart += #y mapart
execute store result storage mapart:arg y int 1 run scoreboard players get #t mapart
scoreboard players operation #t mapart = #oz mapart
scoreboard players operation #t mapart += #z mapart
execute store result storage mapart:arg z int 1 run scoreboard players get #t mapart
function mapart:inti/pasang with storage mapart:arg

data remove storage mapart:kerja px[0]
scoreboard players add #i mapart 1
scoreboard players add #z mapart 1
execute if score #z mapart >= #H mapart run function mapart:inti/kolom_baru
