execute if score .create.keys.black.order_in_octave.index piano matches 6.. \
    run scoreboard players set .create.keys.black.order_in_octave.index piano 0
execute if score .create.keys.black.order_in_octave.index piano matches ..5 \
    run scoreboard players add .create.keys.black.order_in_octave.index piano 1

scoreboard players add .create.keys.black.index piano 1

execute if score .create.keys.black.index piano < .create.keys.black.total piano positioned ~0.25 ~ ~ run function piano:create_black_keys