#! /bin/bash


echo "Uninstalling LED's routines and services..."

# stops services and routines
# old service: 'keyboard_leds'
status=$(sudo systemctl is-active keyboard_leds)
if [ $status = "active" ]; then
    echo "Service 'keyboard_leds' is active -> turning off"
    sudo systemctl stop keyboard_leds
fi
enabled=$(sudo systemctl is-enabled keyboard_leds)
if [ $enabled = "is-enabled" ]; then
    echo "Service 'keyboard_leds' is enabled -> disabling"
    sudo systemctl disable keyboard_leds
fi

# newer service: 'unlock-leds'
status=$(sudo systemctl is-active unlock-leds)
if [ $status = "active" ]; then
    echo "Service 'unlock-leds' is active -> turning off"
    sudo systemctl stop unlock-leds
fi
enabled=$(sudo systemctl is-enabled unlock-leds)
if [ $enabled = "is-enabled" ]; then
    echo "Service 'unlock-leds' is enabled -> disabling"
    sudo systemctl disable unlock-leds
fi

# removing very old routine: 'keyboard_switch.sh' (if still exists)
if [ -f /usr/local/bin/keyboard_switch.sh ]
then
    echo "Old file detected: /usr/local/bin/keyboard_switch.sh"
    echo "erasing file"
    sudo rm /usr/local/bin/keyboard_switch.sh
fi

# removing Systemd service files
if [ -f /etc/systemd/system/keyboard_leds.service ]
then
    sudo rm /etc/systemd/system/keyboard_leds.service
    echo "Systemd service 'keyboard_leds' removed"
fi
if [ -f /etc/systemd/system/unlock-leds.service ]
then
    sudo rm /etc/systemd/system/unlock-leds.service
    echo "Systemd service 'unlock-leds' removed"
fi

# removing user permissions (old routines)
if [ -f /etc/sudoers.d/leds_wayland ]
then
    sudo rm /etc/sudoers.d/leds_wayland
    echo "User permissions removed"
fi

# reloading services - forcing initialization
sudo systemctl daemon-reload

# removing all routines
if [ -d /opt/led-wayland/ ]
then
    sudo rm -r /opt/led-wayland/
    echo "Control LEDs routines uninstalled"
fi

# removing user services
list=`ls /home`
for user in ${list[*]}
    do
        # only folders are accepted
        if [ -d /home/$user ];then
            echo "User '$user' found -> erasing 'write-leds' service"
            if [ -f /home/$user/.config/systemd/user/write-leds.service ];then
                sudo rm /home/$user/.config/systemd/user/write-leds.service
            fi
        fi
    done


echo ""
echo "Done! 'led-wayland' is now uninstalled"
