#! /bin/bash

## This routine explores the system for LEDS and tries to write '1' (ON) or '0' (OFF) to them

trap sigusr1_handler SIGUSR1

function sigusr1_handler() {
    if [ $leds_value -eq 1 ]
    then
        leds_value=0
    else
        leds_value=1
    fi
    echo "\nSIGUSR1 received - LEDs value: $leds_value"
}


led_folder="/sys/class/leds/"
cd $led_folder

delay=$1
content=`ls`
pattern="input"
key="scrolllock"
leds_value=1


while :
do
    # every inner folder is tested
    for inner_folder in ${content[*]}
    do
        # folders as '/sys/class/leds/input3::scrolllock' are searched
        condition_1=`echo $inner_folder | grep $pattern | wc -l`
        condition_2=`echo $inner_folder | grep $key | wc -l`
        if [ $condition_1 -ge 1 -a $condition_2 -ge 1 ]
        then
            # composing LED path
            led_path="$led_folder$inner_folder/brightness"
            # if LED exists then it's value is updated
            if test -f $led_path
            then
                echo $leds_value >> $led_path
            fi

        fi

    done

sleep $delay;
done
