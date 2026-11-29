# Resolve the exact player's profile using the 26.3 loot format.
tag @s add lb_profile
$execute as @a[nbt={UUID:$(uuid)},limit=1] run loot replace entity @e[type=item_display,tag=lb_profile,limit=1,sort=nearest] contents loot {pools:[{rolls:1,entries:[{type:"minecraft:item",name:"minecraft:player_head",modifier:{type:"minecraft:fill_player_head",entity:"this"}}]}]}
data modify storage time:leaderboard entry.name set value {text:""}
data modify storage time:leaderboard entry.name.text set from entity @s item.components."minecraft:profile".name
kill @s
