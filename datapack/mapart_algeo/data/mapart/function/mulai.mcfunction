function mapart:data/gambar
execute store result score #W mapart run data get storage mapart:gambar w
execute store result score #H mapart run data get storage mapart:gambar h
execute store result score #mode mapart run data get storage mapart:gambar mode
execute store result score #batch mapart run data get storage mapart:gambar batch
execute store result score #dither mapart run data get storage mapart:gambar dither
execute store result score #batas mapart run data get storage mapart:gambar batas
scoreboard players operation #b2 mapart = #batas mapart
scoreboard players operation #b2 mapart *= #batas mapart
scoreboard players operation #total mapart = #W mapart
scoreboard players operation #total mapart *= #H mapart

execute align xyz run summon minecraft:marker ~ ~ ~ {Tags:["mapart_asal"]}
execute as @e[type=minecraft:marker,tag=mapart_asal] run function mapart:inti/baca_asal
kill @e[type=minecraft:marker,tag=mapart_asal]

execute if score #mode mapart matches 0 run data modify storage mapart:data pal set from storage mapart:data pal_datar
execute if score #mode mapart matches 1 run data modify storage mapart:data pal set from storage mapart:data pal_tangga
data modify storage mapart:kerja px set from storage mapart:gambar px
data modify storage mapart:kerja e0 set from storage mapart:gambar nol
data modify storage mapart:kerja e1 set from storage mapart:gambar nol
scoreboard players set #i mapart 0
scoreboard players set #x mapart 0
scoreboard players set #z mapart 0
scoreboard players set #y mapart 0

execute store result storage mapart:fl x1 int 1 run scoreboard players get #ox mapart
scoreboard players operation #t mapart = #oz mapart
scoreboard players remove #t mapart 1
execute store result storage mapart:fl z1 int 1 run scoreboard players get #t mapart
scoreboard players operation #t mapart = #ox mapart
scoreboard players operation #t mapart += #W mapart
scoreboard players remove #t mapart 1
execute store result storage mapart:fl x2 int 1 run scoreboard players get #t mapart
scoreboard players operation #t mapart = #oz mapart
scoreboard players operation #t mapart += #H mapart
scoreboard players remove #t mapart 1
execute store result storage mapart:fl z2 int 1 run scoreboard players get #t mapart
function mapart:inti/forceload_tambah with storage mapart:fl

bossbar remove mapart:progres
bossbar add mapart:progres {"text":"Map Art Algeo"}
execute store result bossbar mapart:progres max run scoreboard players get #total mapart
bossbar set mapart:progres value 0
bossbar set mapart:progres players @a
tellraw @a [{"text":"[MapArt] ","color":"aqua"},{"text":"mulai di x=","color":"gray"},{"score":{"name":"#ox","objective":"mapart"}},{"text":" y=","color":"gray"},{"score":{"name":"#oy","objective":"mapart"}},{"text":" z=","color":"gray"},{"score":{"name":"#oz","objective":"mapart"}}]
schedule function mapart:inti/proses 20t
