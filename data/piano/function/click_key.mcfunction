data modify storage piano:internal key_position set from entity @s Pos[0]
data remove entity @s interaction
execute at @s align z positioned ~-0.0625 ~ ~ run data modify entity @n[type=minecraft:block_display, tag=piano] transformation.left_rotation set value [0.01f, 0.0f, 0.0f, 1.0f]
function piano:play_note