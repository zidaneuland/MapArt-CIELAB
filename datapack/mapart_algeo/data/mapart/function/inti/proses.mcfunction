execute if score #i mapart >= #total mapart run return run function mapart:inti/selesai
scoreboard players operation #sisa mapart = #batch mapart
function mapart:inti/batch
execute store result bossbar mapart:progres value run scoreboard players get #i mapart
schedule function mapart:inti/proses 1t
