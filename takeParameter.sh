#!/bin/bash
#
# This is a practice of my bash script skills
#
# Program:
#	Take parameters by command line.
# History:
# 2025/09/11	I-Tang Weng	
# First release

case $1 in
    "Hello")
        echo "Hello, How are you?"
        ;;
    "hello")
        echo "Hello, How are you?"
        ;;
    "")
        echo "You must input parameter after the script name >ex:./takeParameter.sh {Hello}"
        ;;
    *)
        echo "I don't know what you mean"
        ;;
esac

exit 0