function mapart:inti/forceload_hapus with storage mapart:fl
bossbar remove mapart:progres
data remove storage mapart:kerja px
data remove storage mapart:kerja p
data remove storage mapart:kerja e0
data remove storage mapart:kerja e1
tellraw @a [{"text":"[MapArt] ","color":"aqua"},{"text":"selesai, ","color":"gray"},{"score":{"name":"#i","objective":"mapart"}},{"text":" piksel dipasang","color":"gray"}]
