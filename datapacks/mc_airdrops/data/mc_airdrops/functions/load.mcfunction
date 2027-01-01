scoreboard objectives add mc_ad_timer dummy
scoreboard objectives add mc_ad_x dummy
scoreboard objectives add mc_ad_y dummy
scoreboard objectives add mc_ad_z dummy

scoreboard players add #airdrop mc_ad_timer 0

schedule function mc_airdrops:tick_minute 1200t replace
