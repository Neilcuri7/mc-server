execute as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1.0 0.6
tellraw @a ["",{"text":"[DIRECTOR] ","color":"dark_red","bold":true},{"text":"¡CACERÍA! ","color":"gold","bold":true},{"text":"Un superviviente ha sido marcado (Glowing 45s). ¡Protéjanlo!","color":"red"}]

execute as @r at @s run function mc_director:bounty_target
