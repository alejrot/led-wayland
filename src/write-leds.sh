#! /bin/bash

## This routine explores the system for LEDS and tries to write '1' (ON) or '0' (OFF) to them

state_changes=1

notification_id="$(notify-send -p  -u low  -u low -t 1000 \
    -a "Led Wayland" -i input-keyboard-symbolic \
    "Keyboard lights routine is running" \
    )"

function sigusr1_handler() {
    if [ $leds_value -eq 1 ]
    then
        leds_value=0
        notify-send -r $notification_id  -u low -t 1000 \
            -a "Led Wayland" -i input-keyboard-symbolic \
            "Keyboard lights turned OFF"
    else
        leds_value=1
        notify-send -r $notification_id  -u low -t 1000 \
            -a "Led Wayland" -i input-keyboard-symbolic \
            "Keyboard lights turned ON"
    fi
    state_changes=1
    echo "\nSIGUSR1 received - LEDs value: $leds_value"
}


trap sigusr1_handler SIGUSR1


led_folder="/sys/class/leds/"
cd $led_folder

delay=$1
pattern="input"
key="scrolllock"
leds_value=1


while :
do

    if [ $state_changes -eq 1 ]
    then

        # every inner folder is tested
        content=$(ls)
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
        state_changes=0
    fi

    sleep $delay;

done
