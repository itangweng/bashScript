#!/bin/bash
#
# This is a practice of my bash script skills
#
# Program:
#	Input your birthday, and return the countdown to your next birthday.
# History:
# 2025/09/10	I-Tang Weng	
# First release

read -p "Please input your birthday (mm/dd >ex:1231) :" get
btd=$(echo ${get} | grep '[0-9]\{4\}')
[ "$btd" == "" ] && echo "You must input your birthday" && exit 1
mm=$(echo ${btd} | cut -c1-2)
if [ "$mm" -gt 12 -o "$mm" -lt 1 ]; then
    echo "Wrong month format"
    exit 2
fi
dd=$(echo ${btd} | cut -c3-4)
if [ "$dd" == "" ]; then
    echo "Wrong day format"
    exit 3
fi
case $mm in
    01|03|05|07|08|10|12)
        [ "$dd" -gt 31 ] && echo "Wrong day format" && exit 4
        ;;
    04|06|09|11)
        [ "$dd" -gt 30 ] && echo "Wrong day format" && exit 5
        ;;
    02)
        [ "$dd" -gt 29 ] && echo "Wrong day format" && exit 6
        ;;
esac
date1=$(date "+%m%d")
if [ "$date1" -lt "$btd" -o "$date1" == "$btd" ]; then
    btd=$(date --date="$(date +%Y)${btd}" +%Y%m%d)
else
    btd=$(date --date="$(date +%Y)${btd} + 1 year" +%Y%m%d)
fi
date1=$(date "+%Y%m%d")

btd_s=$(date --date="${btd}" +%s)
date1_s=$(date --date="${date1}" +%s)
sec=$(( (btd_s - date1_s) ))
day=$(( sec / 60 / 60 / 24 ))
echo "Today is $(date --date="$date1" +"%m-%d,%Y")."
echo "Your next birthday is on $(date --date="$btd" +"%m-%d,%Y")."
echo "There are $day days to your birthday."