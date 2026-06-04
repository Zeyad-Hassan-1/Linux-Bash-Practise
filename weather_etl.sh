#! /usr/bin/bash
city_name=Casablanca
curl -s wttr.in/$city_name?T --output weather_report
#To extract Current Temperature
obs_temp=$(curl -s wttr.in/$city_name?T | grep -m 1 '°.' | grep -Eo -e '-?[[:digit:]].*')
echo "The current Temperature of $city: $obs_temp"
fc_temp=$(curl -s wttr.in/$city_name?T | grep -Eo "[0-9]+(\([0-9]+\))?\s+°C" | sed -n '7p')
echo "The forecasted temperature for noon tomorrow for $city : $fc_temp"
TZ='Morocco/Casablanca'

# Use command substitution to store the current day, month, and year in corresponding shell variables:
day=$(TZ='Morocco/Casablanca' date -u +%d) 
month=$(TZ='Morocco/Casablanca' date +%m)
year=$(TZ='Morocco/Casablanca' date +%Y)

record=$(echo -e "$year\t$month\t$day\t$obs_temp\t$fc_temp")
echo "$record">>rx_poc.log
