scoreboard players set #airdrop mc_ad_timer 0

kill @e[type=minecraft:marker,tag=mc_airdrop_tmp]

execute if entity @a in minecraft:overworld as @r at @s run function mc_airdrops:spawn_near_player
