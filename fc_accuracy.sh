#! /usr/bin/bash
yesterday_fc=$(tail -2 rx_poc.log | head -1 |cut -d "	" -f 5| grep -Eo '^[0-9]+')
today_fc=$(tail -1 rx_poc.log | head -1 |cut -d "	" -f 4| grep -Eo '^[0-9]+')
year=$(tail -1 rx_poc.log | head -1 |cut -d "	" -f 1)
month=$(tail -1 rx_poc.log | head -1 |cut -d "	" -f 2)
day=$(tail -1 rx_poc.log | head -1 |cut -d "	" -f 3)
accuracy=$(($yesterday_fc - $today_fc))
echo "accuracy is $accuracy"
if [ -1 -le $accuracy ] && [ $accuracy -le 1 ]
then
	accuracy_range=excellent
elif [ -2 -le $accuracy ] && [ $accuracy -le 2 ]
then
	accuracy_range=good
elif [ -3 -le $accuracy ] && [ $accuracy -le 3 ]
then
	accuracy_range=fair
else
	accuracy_range=poor
fi

echo -e "$year\t$month\t$day\t$today_fc\t$yesterday_fc\t$accuracy\t$accuracy_range" >> historical_fc_accuracy.tsv
