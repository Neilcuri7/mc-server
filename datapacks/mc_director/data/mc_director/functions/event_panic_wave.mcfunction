execute as @a at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.8 0.7
tellraw @a ["",{"text":"[DIRECTOR] ","color":"dark_red","bold":true},{"text":"¡Alerta de pánico! Una oleada rápida de infectados se acerca...","color":"red"}]
execute at @r run summon minecraft:zombie ~18 ~1 ~8 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.32d}]}
execute at @r run summon minecraft:zombie ~-18 ~1 ~8 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.32d}]}
execute at @r run summon minecraft:zombie ~14 ~1 ~-14 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.32d}]}
execute at @r run summon minecraft:zombie ~-14 ~1 ~-14 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.32d}]}
execute at @r run summon minecraft:zombie ~0 ~1 ~20 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.32d}]}
execute at @r run summon minecraft:zombie ~0 ~1 ~-20 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.32d}]}
