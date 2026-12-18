#! /bin/bash


echo "Uninstalling LED's routines and services..."

# stops services and routines
sudo systemctl stop keyboard_leds
pid=`pgrep keyboard_leds`
kill -SIGKILL  $pid


# removing Systemd service
if [ -f /etc/systemd/system/keyboard_leds.service ]
then
    sudo rm /etc/systemd/system/keyboard_leds.service
    echo "Systemd service removed"
fi


# removing user permissions
if [ -f /etc/sudoers.d/leds_wayland ]
then
    sudo rm /etc/sudoers.d/leds_wayland
    echo "User permissions removed"
fi

# reloading services - forcing initialization
sudo systemctl daemon-reload

# removing all routines
sudo rm -r /opt/led-wayland/
echo ""


echo "Done!"
echo "LEDs routines uninstalled"
