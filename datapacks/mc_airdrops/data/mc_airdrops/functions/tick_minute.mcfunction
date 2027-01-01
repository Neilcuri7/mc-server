schedule function mc_airdrops:tick_minute 1200t replace

execute if entity @a run scoreboard players add #airdrop mc_ad_timer 1
execute if score #airdrop mc_ad_timer matches 45.. run function mc_airdrops:spawn_now
