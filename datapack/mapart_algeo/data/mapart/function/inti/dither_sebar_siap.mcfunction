# galat kuantisasi = vektor Lab target - vektor Lab palet terpilih
scoreboard players operation #rL mapart = #L mapart
scoreboard players operation #rL mapart -= #pL mapart
scoreboard players operation #rA mapart = #A mapart
scoreboard players operation #rA mapart -= #pA mapart
scoreboard players operation #rB mapart = #B mapart
scoreboard players operation #rB mapart -= #pB mapart
# dither luminans: proyeksi galat ke sumbu L
execute if score #dither mapart matches 2 run scoreboard players set #rA mapart 0
execute if score #dither mapart matches 2 run scoreboard players set #rB mapart 0
execute if score #batas mapart matches 1.. run function mapart:inti/batasi_galat
function mapart:inti/dither_sebar with storage mapart:arg
