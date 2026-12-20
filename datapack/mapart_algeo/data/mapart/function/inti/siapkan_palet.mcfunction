data modify storage mapart:data pal_datar set value []
data modify storage mapart:data pal_tangga set value []
data modify storage mapart:kerja mentah set from storage mapart:data palet_mentah
function mapart:inti/olah_palet
data remove storage mapart:kerja mentah
