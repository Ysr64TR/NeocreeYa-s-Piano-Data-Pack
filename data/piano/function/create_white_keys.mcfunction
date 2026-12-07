summon minecraft:block_display ~ ~ ~ \
{\
    Tags: ["piano"], \
    interpolation_duration: 1, \
    block_state: {id:"minecraft:white_concrete"}, \
    transformation: \
    {\
        scale: [0.124f, 0.1f, 0.9375f], \
        translation: [0.0005f, 0.0f, 0.0f], \
        left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]\
    }\
}
execute \
    if score .create.keys.white.index piano >= .create.keys.white.lowest_playable piano \
    if score .create.keys.white.index piano < .create.keys.white.highest_playable piano \
        run summon minecraft:interaction ~0.0625 ~ ~0.78125 \
        {\
            Tags: ["piano"], \
            width: 0.125f, \
            height: 0.1f, \
            response: 1b\
        }
scoreboard players add .create.keys.white.index piano 1
execute if score .create.keys.white.index piano < .create.keys.white.total piano positioned ~0.125 ~ ~ run function piano:create_white_keys