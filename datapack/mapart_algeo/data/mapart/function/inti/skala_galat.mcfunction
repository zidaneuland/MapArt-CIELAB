# tebakan awal Newton x0 = (T + n/T) / 2, selalu >= akar(n)
scoreboard players operation #ak mapart = #n mapart
scoreboard players operation #ak mapart /= #batas mapart
scoreboard players operation #ak mapart += #batas mapart
scoreboard players operation #ak mapart /= #2 mapart
function mapart:inti/akar
# r = r * T / |r|
scoreboard players operation #rL mapart *= #batas mapart
scoreboard players operation #rL mapart /= #ak mapart
scoreboard players operation #rA mapart *= #batas mapart
scoreboard players operation #rA mapart /= #ak mapart
scoreboard players operation #rB mapart *= #batas mapart
scoreboard players operation #rB mapart /= #ak mapart
