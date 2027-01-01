# Only keep running while a BOOMER or SPITTER is alive (0% CPU when idle)
execute if entity @e[type=minecraft:zombie,tag=mc_boomer] run schedule function mc_director:specials_tick 40t replace
execute if entity @e[type=minecraft:zombie,tag=mc_spitter] run schedule function mc_director:specials_tick 40t replace

# BOOMER proximity detonation: blindness + nausea + 5 runners
execute as @e[type=minecraft:zombie,tag=mc_boomer] at @s if entity @a[distance=..4] run function mc_director:boomer_explode

# SPITTER acid pool under nearby players (breaks corner camping!)
execute as @e[type=minecraft:zombie,tag=mc_spitter] at @s if entity @p[distance=..12] at @p[distance=..12] run summon minecraft:area_effect_cloud ~ ~0.1 ~ {Radius:3.0f,Duration:120,ReapplicationDelay:20,Color:65280,Effects:[{Id:19b,Amplifier:1b,Duration:100},{Id:20b,Amplifier:0b,Duration:60}]}
