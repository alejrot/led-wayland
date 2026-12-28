#!/bin/bash

## This routine orders to change the LEDs state using a signal

# User LEDS writer service is searched
user=$(id -u)
pid=$(pgrep -u $user write-leds.sh)

# if PID value is empty then receiver service start is required
if [  -z $pid ]; then
    echo "User 'write-leds' service is not working -> activating..."
    systemctl --user daemon-reload
    systemctl --user enable write-leds.service
    systemctl --user start  write-leds.service
    status=$(systemctl --user is-active  write-leds.service)
    if [ $status = "active" ]; then
        echo "Service is now active"
        echo "Try it again!"
    else
        # reporting error
        echo "ERROR - service is not working">&2
    fi
else
    echo "User 'write-leds' service found -> Process ID: $pid"
    echo "Ordering LEDs to switch!"
    kill -SIGUSR1  $pid
fi
