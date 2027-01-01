scoreboard players set #director mc_dir_timer 0

execute if score #director mc_dir_cycle matches 0 run function mc_director:event_panic_wave
execute if score #director mc_dir_cycle matches 1 run function mc_director:event_special_pack
execute if score #director mc_dir_cycle matches 2 run function mc_director:event_roaming_boss
execute if score #director mc_dir_cycle matches 3 run function mc_director:event_toxic_storm
execute if score #director mc_dir_cycle matches 4 run function mc_director:event_blackout_ambush
execute if score #director mc_dir_cycle matches 5 run function mc_director:event_bounty_hunt
execute if score #director mc_dir_cycle matches 6 run function mc_director:event_tank

scoreboard players add #director mc_dir_cycle 1
execute if score #director mc_dir_cycle matches 7.. run scoreboard players set #director mc_dir_cycle 0
