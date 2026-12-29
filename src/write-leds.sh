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

# LEDs status changes when its sighal is received
trap sigusr1_handler SIGUSR1

# system leds folder
led_folder="/sys/class/leds/"
cd $led_folder

# delay as argument
delay=$1
# keyboards LEDs names usually beguins with 'input'
name_pattern="input"
# Usually the LED control is called 'scrolllock'
key="scrolllock"
leds_value=1


while :
do

    # only when a signal is received the LEDs writing is made
    if [ $state_changes -eq 1 ]
    then
        # every inner folder is tested
        content=$(ls)
        for inner_led in ${content[*]}
        do
            # folders as '/sys/class/leds/input3::scrolllock' are searched
            right_name=`echo $inner_led | grep $name_pattern | wc -l`
            right_key=`echo $inner_led | grep $key | wc -l`
            if [ $right_name -ge 1 -a $right_key -ge 1 ]
            then
                # composing LED path
                led_path="$led_folder$inner_led/brightness"
                # if LED exists and it's writable then it's value is updated
                if [ -f $led_path ] && [ -w $led_path ];then
                    echo $leds_value >> $led_path
                fi
            fi
        done
        # this flag avoids repetitive writes
        state_changes=0
    fi
    # delay between updates
    sleep $delay;
done
