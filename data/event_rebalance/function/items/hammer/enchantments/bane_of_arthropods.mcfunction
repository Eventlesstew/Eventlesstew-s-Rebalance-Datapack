scoreboard players set COUNT_A temp 2
execute store result score COUNT_B temp run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:bane_of_arthropods"
execute store result storage balance.hammer_attack bane_of_arthropods float 2 run scoreboard players operation COUNT_A temp += COUNT_B temp