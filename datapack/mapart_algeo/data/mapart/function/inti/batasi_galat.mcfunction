# n = r . r (kuadrat panjang vektor galat)
scoreboard players operation #n mapart = #rL mapart
scoreboard players operation #n mapart *= #rL mapart
scoreboard players operation #t mapart = #rA mapart
scoreboard players operation #t mapart *= #rA mapart
scoreboard players operation #n mapart += #t mapart
scoreboard players operation #t mapart = #rB mapart
scoreboard players operation #t mapart *= #rB mapart
scoreboard players operation #n mapart += #t mapart
execute if score #n mapart > #b2 mapart run function mapart:inti/skala_galat
