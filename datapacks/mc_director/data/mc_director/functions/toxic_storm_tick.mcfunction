# Damage/poison players without a roof directly above them
execute as @a at @s if block ~ ~2 ~ minecraft:air if block ~ ~3 ~ minecraft:air if block ~ ~4 ~ minecraft:air if block ~ ~5 ~ minecraft:air if block ~ ~6 ~ minecraft:air run effect give @s minecraft:poison 4 0 true
execute as @a at @s if block ~ ~2 ~ minecraft:air if block ~ ~3 ~ minecraft:air if block ~ ~4 ~ minecraft:air if block ~ ~5 ~ minecraft:air if block ~ ~6 ~ minecraft:air run effect give @s minecraft:hunger 5 1 true
execute as @a at @s if block ~ ~2 ~ minecraft:air if block ~ ~3 ~ minecraft:air if block ~ ~4 ~ minecraft:air if block ~ ~5 ~ minecraft:air if block ~ ~6 ~ minecraft:air run particle minecraft:spore_blossom_air ~ ~1.5 ~ 1.5 1 1.5 0.05 18 force @s

scoreboard players remove #director mc_dir_toxic 1
execute if score #director mc_dir_toxic matches 1.. run schedule function mc_director:toxic_storm_tick 100t replace
execute if score #director mc_dir_toxic matches ..0 run tellraw @a ["",{"text":"[DIRECTOR] ","color":"dark_red","bold":true},{"text":"La tormenta tóxica se ha disipado.","color":"gray"}]
