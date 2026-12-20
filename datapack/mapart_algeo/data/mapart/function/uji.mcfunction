$data merge storage mapart:arg {r:$(r),g:$(g),b:$(b)}
function mapart:inti/ke_lab
scoreboard players set #best mapart 2147483647
data modify storage mapart:kerja p set from storage mapart:data pal_tangga
function mapart:inti/cari
tellraw @s [{"text":"[MapArt] ","color":"aqua"},{"text":"Lab x100 = (","color":"gray"},{"score":{"name":"#L","objective":"mapart"}},{"text":", "},{"score":{"name":"#A","objective":"mapart"}},{"text":", "},{"score":{"name":"#B","objective":"mapart"}},{"text":")  terdekat: ","color":"gray"},{"storage":"mapart:arg","nbt":"blok","color":"yellow"},{"text":" shade "},{"score":{"name":"#s","objective":"mapart"}},{"text":"  dE2="},{"score":{"name":"#best","objective":"mapart"}}]
