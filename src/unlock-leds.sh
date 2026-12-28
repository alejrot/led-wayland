#! /bin/bash


led_folder="/sys/class/leds/"
cd $led_folder

delay=$1
pattern="input"
key="scrolllock"
# leds_value=1


while :
do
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
                sudo chmod 666 $led_path
                # sudo echo $leds_value >> $led_path
            fi

        fi

    done

sleep $delay;
done
