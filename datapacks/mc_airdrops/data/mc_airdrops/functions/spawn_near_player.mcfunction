summon minecraft:marker ~ ~ ~ {Tags:["mc_airdrop_tmp"]}
spreadplayers ~ ~ 40 110 false @e[type=minecraft:marker,tag=mc_airdrop_tmp,limit=1]
execute as @e[type=minecraft:marker,tag=mc_airdrop_tmp,limit=1] at @s run function mc_airdrops:place_drop
