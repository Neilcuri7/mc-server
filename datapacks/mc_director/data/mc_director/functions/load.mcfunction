scoreboard objectives add mc_dir_timer dummy
scoreboard objectives add mc_dir_cycle dummy
scoreboard players add #director mc_dir_timer 0
scoreboard players add #director mc_dir_cycle 0
schedule function mc_director:tick_minute 1200t replace
