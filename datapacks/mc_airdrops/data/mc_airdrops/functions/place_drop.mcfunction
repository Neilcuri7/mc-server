execute store result score #airdrop mc_ad_x run data get entity @s Pos[0] 1
execute store result score #airdrop mc_ad_y run data get entity @s Pos[1] 1
execute store result score #airdrop mc_ad_z run data get entity @s Pos[2] 1

setblock ~ ~ ~ minecraft:chest{LootTable:"mc_airdrops:chests/supply_drop",CustomName:'{"text":"Caja de Suministros","color":"gold","bold":true}'} keep

particle minecraft:campfire_cosy_smoke ~0.5 ~1 ~0.5 0.3 2 0.3 0.02 40 force @a
particle minecraft:firework ~0.5 ~1.5 ~0.5 0.5 1 0.5 0.05 30 force @a
execute as @a at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 1.0 0.9

tellraw @a ["",{"text":"[AIRDROP] ","color":"gold","bold":true},{"text":"¡Caja de suministros caída en ","color":"yellow"},{"text":"X: ","color":"gray"},{"score":{"name":"#airdrop","objective":"mc_ad_x"},"color":"aqua","bold":true},{"text":"  Y: ","color":"gray"},{"score":{"name":"#airdrop","objective":"mc_ad_y"},"color":"aqua","bold":true},{"text":"  Z: ","color":"gray"},{"score":{"name":"#airdrop","objective":"mc_ad_z"},"color":"aqua","bold":true},{"text":"!","color":"yellow"}]

kill @s
