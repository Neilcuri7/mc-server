execute as @a at @s run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1.0 0.7
tellraw @a ["",{"text":"[DIRECTOR] ","color":"dark_red","bold":true},{"text":"¡TORMENTA TÓXICA! ","color":"dark_green","bold":true},{"text":"El aire es venenoso durante 90 segundos. ¡Busquen techo!","color":"green"}]

scoreboard players set #director mc_dir_toxic 18
schedule function mc_director:toxic_storm_tick 100t replace
