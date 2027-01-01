# Base threat from in-game day progression
execute store result score #director mc_dir_day run time query day
scoreboard players set #director mc_dir_tier 1
execute if score #director mc_dir_day matches 5.. run scoreboard players add #director mc_dir_tier 1
execute if score #director mc_dir_day matches 14.. run scoreboard players add #director mc_dir_tier 1
execute if score #director mc_dir_day matches 25.. run scoreboard players add #director mc_dir_tier 1
execute if score #director mc_dir_day matches 35.. run scoreboard players add #director mc_dir_tier 1

# Evaluate player gear (diamond/netherite armor + heavy PointBlank weapons)
scoreboard players set #director mc_dir_gear 0

execute if entity @a[nbt={ArmorItems:[{id:"minecraft:diamond_boots"}]}] run scoreboard players set #director mc_dir_gear 1
execute if entity @a[nbt={ArmorItems:[{id:"minecraft:diamond_leggings"}]}] run scoreboard players set #director mc_dir_gear 1
execute if entity @a[nbt={ArmorItems:[{id:"minecraft:diamond_chestplate"}]}] run scoreboard players set #director mc_dir_gear 1
execute if entity @a[nbt={ArmorItems:[{id:"minecraft:diamond_helmet"}]}] run scoreboard players set #director mc_dir_gear 1
execute if entity @a[nbt={ArmorItems:[{id:"minecraft:netherite_boots"}]}] run scoreboard players set #director mc_dir_gear 1
execute if entity @a[nbt={ArmorItems:[{id:"minecraft:netherite_leggings"}]}] run scoreboard players set #director mc_dir_gear 1
execute if entity @a[nbt={ArmorItems:[{id:"minecraft:netherite_chestplate"}]}] run scoreboard players set #director mc_dir_gear 1
execute if entity @a[nbt={ArmorItems:[{id:"minecraft:netherite_helmet"}]}] run scoreboard players set #director mc_dir_gear 1

execute if entity @a[nbt={Inventory:[{id:"pointblank:m4a1"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:ak47"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:ak74"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:scarl"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:m249"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:spas12"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:aa12"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:m590"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:p90"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:mp5"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:vector"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:mk14ebr"}]}] run scoreboard players add #director mc_dir_gear 1
execute if entity @a[nbt={Inventory:[{id:"pointblank:m107"}]}] run scoreboard players add #director mc_dir_gear 1

# Cap gear bonus at +2 and combine with day progression (clamped to 1..5)
execute if score #director mc_dir_gear matches 2.. run scoreboard players set #director mc_dir_gear 2
scoreboard players operation #director mc_dir_tier += #director mc_dir_gear
execute if score #director mc_dir_tier matches 5.. run scoreboard players set #director mc_dir_tier 5

# Lightweight passive scaling for unscaled zombies (max 20 per minute)
execute if score #director mc_dir_tier matches 2 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:speed 1000000 0 true
execute if score #director mc_dir_tier matches 3 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:speed 1000000 0 true
execute if score #director mc_dir_tier matches 3 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:resistance 1000000 0 true
execute if score #director mc_dir_tier matches 4 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:speed 1000000 1 true
execute if score #director mc_dir_tier matches 4 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:resistance 1000000 0 true
execute if score #director mc_dir_tier matches 4 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:strength 1000000 0 true
execute if score #director mc_dir_tier matches 5 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:speed 1000000 1 true
execute if score #director mc_dir_tier matches 5 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:resistance 1000000 0 true
execute if score #director mc_dir_tier matches 5 as @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] run effect give @s minecraft:strength 1000000 1 true
execute if score #director mc_dir_tier matches 2.. run tag @e[type=minecraft:zombie,tag=!mc_dir_scaled,limit=20,sort=nearest] add mc_dir_scaled
