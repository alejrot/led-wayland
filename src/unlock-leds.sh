#! /bin/bash
## This routine searchs for new LED elements periodially and gives write permissions to ALL users in system

# system leds folder
leds_folder="/sys/class/leds/"
cd $leds_folder

# delay as argument
delay=$1
# keyboards LEDs names usually beguins with 'input'
name_pattern="input"
# Usually the LED control is called 'scrolllock'
key="scrolllock"

old_detected_leds=""

while :
do
    # every inner folder is tested
    content=$(ls)
    for inner_led in ${content[*]};do

        # folders as '/sys/class/leds/inputN::scrolllock' are searched
        right_name=`echo $inner_led | grep $name_pattern | wc -l`
        right_key=`echo $inner_led | grep $key | wc -l`

        if [ $right_name -ge 1 -a $right_key -ge 1 ];then
            # every detected LED is searched in the old list
            founded_prev=`echo $old_detected_leds | grep $inner_led | wc -l`
            # new elements are missing in old list
            if [ $founded_prev -eq 0 ];then
                echo "New LED found: $inner_led"
                # composing LED path
                led_path="$leds_folder$inner_led/brightness"
                # if LED exists then it's write permissions are updated
                if test -f $led_path
                then
                    sudo chmod 666 $led_path
                fi
            fi
        fi
    done
    # delay between searches
    sleep $delay;
    # this old list helps to detect new devices
    old_detected_leds=$content
done
