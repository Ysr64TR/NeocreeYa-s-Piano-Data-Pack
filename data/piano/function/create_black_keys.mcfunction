function piano:create_black_keys_display
execute \
    if score .create.keys.black.index piano >= .create.keys.black.lowest_playable piano \
    if score .create.keys.black.index piano < .create.keys.black.highest_playable piano \
        run summon minecraft:interaction ~0.0625 ~ ~0.5625 \
        {\
            Tags: ["piano"], \
            width: 0.125f, \
            height: 0.1f, \
            response: 1b\
        }
execute if score .create.keys.black.order_in_octave.index piano matches 7.. \
    run scoreboard players set .create.keys.black.order_in_octave.index piano 0
execute if score .create.keys.black.order_in_octave.index piano matches ..6 \
    run scoreboard players add .create.keys.black.order_in_octave.index piano 1

scoreboard players add .create.keys.black.index piano 1

execute if score .create.keys.black.order_in_octave.index piano matches 1 run return run function piano:create_black_keys_skip_key
execute if score .create.keys.black.order_in_octave.index piano matches 4 run return run function piano:create_black_keys_skip_key

execute if score .create.keys.black.index piano < .create.keys.black.total piano positioned ~0.125 ~ ~ run function piano:create_black_keys