advancement revoke @s only event_rebalance:function/items/enchanted_book/use

tag @s add event.using_enchanted_book
scoreboard players add @s event_rebalance.enchanted_book_use_time 1

execute if score @s event_rebalance.enchanted_book_use_time = 20 static run function event_rebalance:items/enchanted_book/dialog