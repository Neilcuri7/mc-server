execute as @e[type=minecraft:marker,tag=mc_airdrop_alarm,limit=1] at @s run playsound minecraft:block.bell.use master @a[distance=..96] ~ ~ ~ 1.0 0.7
execute as @e[type=minecraft:marker,tag=mc_airdrop_alarm,limit=1] at @s run summon minecraft:zombie ~12 ~1 ~6 {CustomName:'{"text":"Corredor de Alarma","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}
execute as @e[type=minecraft:marker,tag=mc_airdrop_alarm,limit=1] at @s run summon minecraft:zombie ~-12 ~1 ~6 {CustomName:'{"text":"Corredor de Alarma","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}
execute as @e[type=minecraft:marker,tag=mc_airdrop_alarm,limit=1] at @s run summon minecraft:zombie ~6 ~1 ~-12 {CustomName:'{"text":"Corredor de Alarma","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}
execute as @e[type=minecraft:marker,tag=mc_airdrop_alarm,limit=1] at @s run summon minecraft:zombie ~-6 ~1 ~-12 {CustomName:'{"text":"Corredor de Alarma","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}

scoreboard players remove #director mc_dir_alarm 1
execute if score #director mc_dir_alarm matches 1.. run schedule function mc_director:airdrop_alarm_wave 300t replace
execute if score #director mc_dir_alarm matches ..0 run kill @e[type=minecraft:marker,tag=mc_airdrop_alarm]
