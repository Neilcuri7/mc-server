schedule function mc_director:tick_minute 1200t replace
execute if entity @a run scoreboard players add #director mc_dir_timer 1
execute if score #director mc_dir_timer matches 18.. run function mc_director:trigger_event
