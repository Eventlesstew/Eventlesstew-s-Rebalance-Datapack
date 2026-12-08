execute unless entity @s[tag=event_rebalance.bane_of_arthropods] run return fail

scoreboard players remove @s event_rebalance.bane_of_arthropods 1
execute if score @s event_rebalance.bane_of_arthropods > 0 static run return fail

tag @s remove event_rebalance.bane_of_arthropods
playsound enchant.bane_of_arthropods.deactivate player @a ~ ~ ~ 2