summon minecraft:zombie ~2 ~1 ~2 {CustomName:'{"text":"Guardián del Suministro","color":"red","bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,CanBreakDoors:1b,DeathLootTable:"mc_director:entities/guardian_reward",Attributes:[{Name:"minecraft:generic.max_health",Base:60.0d},{Name:"minecraft:generic.movement_speed",Base:0.27d},{Name:"minecraft:generic.attack_damage",Base:6.0d},{Name:"minecraft:generic.knockback_resistance",Base:0.4d}],Health:60.0f,ArmorItems:[{id:"minecraft:iron_boots",Count:1b},{id:"minecraft:iron_leggings",Count:1b},{id:"minecraft:iron_chestplate",Count:1b},{id:"minecraft:iron_helmet",Count:1b}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],HandItems:[{id:"minecraft:iron_axe",Count:1b},{}],HandDropChances:[0.0f,0.0f]}

# Extraction alarm: 2 mini-waves drawn to the airdrop location
kill @e[type=minecraft:marker,tag=mc_airdrop_alarm]
summon minecraft:marker ~ ~ ~ {Tags:["mc_airdrop_alarm"]}
scoreboard players set #director mc_dir_alarm 2
tellraw @a ["",{"text":"[ALARMA] ","color":"gold","bold":true},{"text":"¡La caja de suministros activó una alarma! 2 oleadas se acercan...","color":"yellow"}]
schedule function mc_director:airdrop_alarm_wave 300t replace
