function mapart:inti/lut_lin with storage mapart:arg

# [X Y Z]^T = M * [r g b]_linear^T, koefisien M dikali 10000
scoreboard players operation #X mapart = #lr mapart
scoreboard players operation #X mapart *= #m11 mapart
scoreboard players operation #t mapart = #lg mapart
scoreboard players operation #t mapart *= #m12 mapart
scoreboard players operation #X mapart += #t mapart
scoreboard players operation #t mapart = #lb mapart
scoreboard players operation #t mapart *= #m13 mapart
scoreboard players operation #X mapart += #t mapart
scoreboard players operation #X mapart /= #10000 mapart

scoreboard players operation #Y mapart = #lr mapart
scoreboard players operation #Y mapart *= #m21 mapart
scoreboard players operation #t mapart = #lg mapart
scoreboard players operation #t mapart *= #m22 mapart
scoreboard players operation #Y mapart += #t mapart
scoreboard players operation #t mapart = #lb mapart
scoreboard players operation #t mapart *= #m23 mapart
scoreboard players operation #Y mapart += #t mapart
scoreboard players operation #Y mapart /= #10000 mapart

scoreboard players operation #Z mapart = #lr mapart
scoreboard players operation #Z mapart *= #m31 mapart
scoreboard players operation #t mapart = #lg mapart
scoreboard players operation #t mapart *= #m32 mapart
scoreboard players operation #Z mapart += #t mapart
scoreboard players operation #t mapart = #lb mapart
scoreboard players operation #t mapart *= #m33 mapart
scoreboard players operation #Z mapart += #t mapart
scoreboard players operation #Z mapart /= #10000 mapart

# indeks LUT f = round(N * X / Xn), dibatasi ke [0, N]
scoreboard players operation #X mapart *= #N mapart
scoreboard players operation #X mapart += #Xh mapart
scoreboard players operation #X mapart /= #Xn mapart
scoreboard players operation #X mapart < #N mapart
scoreboard players operation #X mapart > #0 mapart
scoreboard players operation #Y mapart *= #N mapart
scoreboard players operation #Y mapart += #Yh mapart
scoreboard players operation #Y mapart /= #Yn mapart
scoreboard players operation #Y mapart < #N mapart
scoreboard players operation #Y mapart > #0 mapart
scoreboard players operation #Z mapart *= #N mapart
scoreboard players operation #Z mapart += #Zh mapart
scoreboard players operation #Z mapart /= #Zn mapart
scoreboard players operation #Z mapart < #N mapart
scoreboard players operation #Z mapart > #0 mapart
execute store result storage mapart:arg ix int 1 run scoreboard players get #X mapart
execute store result storage mapart:arg iy int 1 run scoreboard players get #Y mapart
execute store result storage mapart:arg iz int 1 run scoreboard players get #Z mapart
function mapart:inti/lut_f with storage mapart:arg

# L = 116 fy - 16, a = 500 (fx - fy), b = 200 (fy - fz), hasil dikali 100
scoreboard players operation #L mapart = #fy mapart
scoreboard players operation #L mapart *= #116 mapart
scoreboard players operation #L mapart /= #100 mapart
scoreboard players remove #L mapart 1600
scoreboard players operation #A mapart = #fx mapart
scoreboard players operation #A mapart -= #fy mapart
scoreboard players operation #A mapart *= #5 mapart
scoreboard players operation #B mapart = #fy mapart
scoreboard players operation #B mapart -= #fz mapart
scoreboard players operation #B mapart *= #2 mapart
