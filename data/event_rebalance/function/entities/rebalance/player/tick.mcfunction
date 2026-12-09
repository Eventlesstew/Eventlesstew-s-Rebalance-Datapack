xp set @s 40 levels
tag @s remove event.welding_repair

function event_rebalance:entities/rebalance/player/bossbar_tags

execute if entity @a[advancements={event_rebalance:husbandry/castaway=false}] run function event_rebalance:advancements/castaway/timer_tick
execute if entity @a[advancements={event_rebalance:construction/on_a_rail=false}] run function event_rebalance:advancements/on_a_rail/tick

function event_rebalance:items/enchanted_book/tick
function event_rebalance:enchantments/bane_of_arthropods/tick

execute unless score @s event.reset_items = 0 static as @a run function event_rebalance:reset_items

execute unless entity @s[tag=event.using_magnet] run attribute @s gravity modifier remove event.magnet
tag @s remove event.using_magnet

execute at @s if predicate event_rebalance:item/compass/holding run function event_rebalance:items/compass/get

execute at @s run function event_rebalance:items/speed_meter/get
execute if predicate event_rebalance:item/speed_meter/holding run function event_rebalance:items/speed_meter/activate
execute unless predicate event_rebalance:item/speed_meter/holding run function event_rebalance:items/speed_meter/deactivate

execute if score @s event.player_deaths >= 1 static run function event_rebalance:entities/rebalance/player/on_respawn