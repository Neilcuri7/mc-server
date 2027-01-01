schedule function mc_director:tick_minute 1200t replace

execute if entity @a run function mc_director:evaluate_threat
execute if entity @a run scoreboard players add #director mc_dir_timer 1

execute if score #director mc_dir_tier matches 1 if score #director mc_dir_timer matches 18.. run function mc_director:trigger_event
execute if score #director mc_dir_tier matches 2 if score #director mc_dir_timer matches 14.. run function mc_director:trigger_event
execute if score #director mc_dir_tier matches 3 if score #director mc_dir_timer matches 11.. run function mc_director:trigger_event
execute if score #director mc_dir_tier matches 4 if score #director mc_dir_timer matches 8.. run function mc_director:trigger_event
execute if score #director mc_dir_tier matches 5.. if score #director mc_dir_timer matches 6.. run function mc_director:trigger_event
