#!/bin/bash

## This routine orders to change the LEDs state using a signal

pid=`pgrep write-leds`

echo "Keyboard LEDs are switching!"
echo "Process ID: $pid"

kill -SIGUSR1  $pid
