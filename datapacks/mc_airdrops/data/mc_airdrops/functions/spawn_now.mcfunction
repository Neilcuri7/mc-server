scoreboard players set #airdrop mc_ad_timer 0

execute if entity @a in minecraft:overworld at @r run summon minecraft:marker ~ ~ ~ {Tags:["mc_airdrop_tmp"]}
execute if entity @a in minecraft:overworld at @r run spreadplayers ~ ~ 50 140 false @e[type=minecraft:marker,tag=mc_airdrop_tmp,limit=1]
execute in minecraft:overworld as @e[type=minecraft:marker,tag=mc_airdrop_tmp,limit=1] at @s run function mc_airdrops:place_drop
