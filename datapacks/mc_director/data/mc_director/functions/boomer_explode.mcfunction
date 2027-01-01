particle minecraft:explosion_emitter ~ ~1 ~ 0.5 0.5 0.5 0 2 force @a[distance=..32]
playsound minecraft:entity.generic.explode master @a[distance=..32] ~ ~ ~ 1.0 0.8
effect give @a[distance=..6] minecraft:blindness 6 0 true
effect give @a[distance=..6] minecraft:nausea 8 0 true
tellraw @a[distance=..18] ["",{"text":"[BOOMER] ","color":"green","bold":true},{"text":"¡Explosión tóxica! ¡Los infectados escucharon el estruendo!","color":"yellow"}]

summon minecraft:zombie ~4 ~0.5 ~2 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}
summon minecraft:zombie ~-4 ~0.5 ~2 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}
summon minecraft:zombie ~2 ~0.5 ~-4 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}
summon minecraft:zombie ~-2 ~0.5 ~-4 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}
summon minecraft:zombie ~0 ~0.5 ~5 {CustomName:'{"text":"Corredor Infectado","color":"yellow"}',Tags:["mc_dir_scaled"],Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.33d}]}

kill @s
