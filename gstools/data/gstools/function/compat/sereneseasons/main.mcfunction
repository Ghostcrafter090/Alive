# Define
scoreboard objectives add seasonGrabberIndex dummy
scoreboard objectives add currentSeasonDayOld dummy
scoreboard objectives add currentSeason dummy
scoreboard objectives add currentSubSeason dummy
scoreboard objectives add currentSeasonDay dummy
scoreboard objectives add sereneSeasonsIsLoaded dummy

# Main
function gstools:compat/sereneseasons/main/is_loaded
execute unless entity @e[tag=gstools_worker,type=marker,scores={isSereneSeasonsPresent=1..}] run function gstools:compat/sereneseasons/main/is_unloaded