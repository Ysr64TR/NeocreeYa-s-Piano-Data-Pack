tellraw @a "Piano Data Pack is Loaded"
data modify storage piano:internal pitches set value [0.0f, 0.53f, 0.56f, 0.6f, 0.63f, 0.67f, 0.7f, 0.75f, 0.8f, 0.85f, 0.9f, 0.95f, 1.0f, 1.06f, 1.12f, 1.2f, 1.25f, 1.32f, 1.4f, 1.5f, 1.6f, 1.7f, 1.8f, 1.9f, 2.0f]
scoreboard objectives add piano dummy "Piano"
scoreboard players set .create.keys.white.total piano 52
scoreboard players set .create.keys.white.lowest_playable piano 6
scoreboard players set .create.keys.white.highest_playable piano 48

scoreboard players set .create.keys.black.total piano 50
scoreboard players set .create.keys.black.lowest_playable piano 5
scoreboard players set .create.keys.black.highest_playable piano 48