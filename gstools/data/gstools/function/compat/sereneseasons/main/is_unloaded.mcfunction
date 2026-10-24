# Define
scoreboard objectives add seasonGrabberIndex dummy
scoreboard objectives add currentSeasonDayOld dummy

# Main
execute as @e[tag=gstools_worker,type=marker] run scoreboard players operation @s currentSeasonDayOld = @s currentSeasonDay
execute as @e[tag=gstools_worker,type=marker] run scoreboard players operation @s currentSeasonDay = @s gameTime
execute as @e[tag=gstools_worker,type=marker] run scoreboard players operation @s currentSeasonDay /= @s 2400
execute as @e[tag=gstools_worker,type=marker] run scoreboard players operation @s currentSeasonDay *= @s 59
execute as @e[tag=gstools_worker,type=marker] run scoreboard players operation @s currentSeasonDay /= @s 960
execute as @e[tag=gstools_worker,type=marker] run scoreboard players add @s currentSeasonDay 1

execute as @e[type=marker,tag=gstools_worker] run scoreboard players operation @s currentSubSeason = @s currentSeasonDay
execute as @e[type=marker,tag=gstools_worker] run scoreboard players operation @s currentSubSeason %= @s 5

execute as @e[type=marker,tag=gstools_worker] run scoreboard players operation @s currentSeason = @s currentSeasonDay
execute as @e[type=marker,tag=gstools_worker] run scoreboard players operation @s currentSeason /= @s 15

execute as @e[type=marker,tag=gstools_worker] if entity @s[scores={currentSeasonDay=1..60}] run function gstools:compat/sereneseasons/temperature/season

execute as @a at @s run function gstools:compat/sereneseasons/temperature