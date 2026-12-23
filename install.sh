#! /bin/bash

echo "Installing LEDs control for Wayland"

# stops task if they're already working
echo "It assumes Systemd's service is enabled"
sudo systemctl stop keyboard_leds

# copy repository to 'opt' system directory
echo "Copying repository to '/opt' folder"
# cd ..
# sudo cp -r led-wayland/ /opt
if [ -d /opt/led-wayland ]
then
    echo "Folder exists already"
else
    echo "Creating folder"
    mkdir /opt/led-wayland
fi

sudo cp -r src/* /opt/led-wayland
echo "Repository routines copied"


# uninstall old version if exists
sudo chmod +x ./erasing_old.sh ||./erasing_old.sh

## PERIODIC TASKS
# super user - unlocks LED's write permission to everyone
sudo chmod +x /opt/led-wayland/write_leds.sh
# users - pushes LED's status (to ON by default)
sudo chmod 666 /opt/led-wayland/write_leds.sh
# users - sends signal to LED's manager
sudo chmod 666 /opt/led-wayland/switch.sh

# Systemd services
# super user
sudo cp systemd/unlock_leds.service /etc/systemd/system/
# enables auto-init
sudo systemctl daemon-reload
sudo systemctl start unlock_leds

## human users - have it's own folder in '/home'
list=`ls /home`
for user in ${list[*]}
    do
        # only folders are accepted
        if [ -d /home/$user ];then
            echo "User '$user' found"
            sudo cp systemd/write_leds.service  /home/$user/.config/systemd/user/write_leds.service
            sudo chown -R $user /home/$user/.config/systemd/user/write_leds.service
        fi
    done

echo "Done!"
echo ""
# echo "Now the LEDs should turn on automatically"
# echo "To turn off LEDs or turn on again execute:"
# echo "sudo /opt/led-wayland/switching.sh"
