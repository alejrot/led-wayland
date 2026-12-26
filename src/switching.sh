#!/bin/bash

## This routine orders to change the LEDs state using a signal

# LEDS writer service is searched
pid=$(pgrep write-leds)

# if PID value is empty then receiver service start is required


if [  -z $pid ]; then
    echo "User 'write-leds' service is not working -> activating..."
    systemctl --user daemon-reload
    systemctl --user enable write-leds.service
    systemctl --user start  write-leds.service
    status=$(systemctl --user is-active  write-leds.service)
    if [ $status = "active" ]; then
        echo "Service is now active"
        pid=$(pgrep write-leds)
    else
        # reporting error
        echo "ERROR - service is not working">&2
    fi
fi

echo "User 'write-leds' service found -> Process ID: $pid"
echo "Ordering LEDs to switch! "
kill -SIGUSR1  $pid


# echo "Keyboard LEDs are switching!"
# echo "Process ID: $pid"

# kill -SIGUSR1  $pid
