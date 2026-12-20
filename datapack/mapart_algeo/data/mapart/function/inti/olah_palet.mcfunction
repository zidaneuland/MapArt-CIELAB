data modify storage mapart:arg r set from storage mapart:kerja mentah[0].rgb[0]
data modify storage mapart:arg g set from storage mapart:kerja mentah[0].rgb[1]
data modify storage mapart:arg b set from storage mapart:kerja mentah[0].rgb[2]
function mapart:inti/ke_lab
data modify storage mapart:kerja e set from storage mapart:kerja mentah[0]
execute store result storage mapart:kerja e.L int 1 run scoreboard players get #L mapart
execute store result storage mapart:kerja e.A int 1 run scoreboard players get #A mapart
execute store result storage mapart:kerja e.B int 1 run scoreboard players get #B mapart
data modify storage mapart:data pal_tangga append from storage mapart:kerja e
execute if data storage mapart:kerja e{s:1} run data modify storage mapart:data pal_datar append from storage mapart:kerja e
data remove storage mapart:kerja mentah[0]
execute if data storage mapart:kerja mentah[0] run function mapart:inti/olah_palet
