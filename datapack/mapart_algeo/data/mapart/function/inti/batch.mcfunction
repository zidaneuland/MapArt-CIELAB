function mapart:inti/piksel
scoreboard players remove #sisa mapart 1
execute if score #sisa mapart matches 1.. if score #i mapart < #total mapart run function mapart:inti/batch
