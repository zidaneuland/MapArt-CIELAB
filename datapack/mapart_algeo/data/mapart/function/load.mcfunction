scoreboard objectives add mapart dummy
scoreboard players set #0 mapart 0
scoreboard players set #2 mapart 2
scoreboard players set #5 mapart 5
scoreboard players set #100 mapart 100
scoreboard players set #116 mapart 116
scoreboard players set #128 mapart 128
scoreboard players set #10000 mapart 10000
scoreboard players set #16 mapart 16
scoreboard players set #w7 mapart 7
scoreboard players set #w3 mapart 3
scoreboard players set #w5 mapart 5
scoreboard players set #batasA mapart -12800
scoreboard players set #batasB mapart 12700
function mapart:data/tabel
function mapart:inti/siapkan_palet
execute store result score #np mapart run data get storage mapart:data pal_tangga
tellraw @a [{"text":"[MapArt] ","color":"aqua"},{"text":"datapack dimuat, jumlah warna palet: ","color":"gray"},{"score":{"name":"#np","objective":"mapart"},"color":"white"}]
