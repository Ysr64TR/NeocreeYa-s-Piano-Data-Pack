tellraw @a "Creating Piano"
scoreboard players set .create.keys.white.index piano 0
scoreboard players set .create.keys.black.index piano 0
scoreboard players set .create.keys.black.order_in_octave.index piano 0
execute align xyz positioned ~0.75 ~ ~ run function piano:create_white_keys
execute align xyz positioned ~0.8125 ~0.08 ~ run function piano:create_black_keys
execute as @e[tag=piano, type=minecraft:block_display] run data modify entity @s transformation.left_rotation set value [0.04f, 0.0f, 0.0f, 0.999f]
schedule function piano:slant_back_keys 2