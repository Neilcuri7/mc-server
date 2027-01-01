scoreboard objectives add mc_dir_timer dummy
scoreboard objectives add mc_dir_cycle dummy
scoreboard objectives add mc_dir_day dummy
scoreboard objectives add mc_dir_gear dummy
scoreboard objectives add mc_dir_tier dummy
scoreboard objectives add mc_dir_toxic dummy
scoreboard objectives add mc_dir_alarm dummy

scoreboard players add #director mc_dir_timer 0
scoreboard players add #director mc_dir_cycle 0
scoreboard players add #director mc_dir_day 0
scoreboard players add #director mc_dir_gear 0
scoreboard players add #director mc_dir_tier 1
scoreboard players add #director mc_dir_toxic 0
scoreboard players add #director mc_dir_alarm 0

schedule function mc_director:tick_minute 1200t replace
