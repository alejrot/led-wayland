#! /bin/bash

echo "Installing LEDs control for Wayland"

# stops task if they're already working
# echo "It assumes Systemd's service is enabled"
#sudo systemctl stop keyboard_leds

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
#sudo chmod +x ./erasing_old.sh ||./erasing_old.sh

## PERIODIC TASKS
# super user - must change LEDs permissions
sudo chmod +x /opt/led-wayland/unlock-leds.sh
# users - should be able to read and execute routines
sudo chmod 555 /opt/led-wayland/write-leds.sh
sudo chmod 555 /opt/led-wayland/switching.sh

# Systemd services
# super user
sudo cp systemd/unlock-leds.service /etc/systemd/system/
# enables auto-init
sudo systemctl daemon-reload
sudo systemctl enable unlock-leds
sudo systemctl start unlock-leds

## human users - have it's own folder in '/home'
list=`ls /home`
for user in ${list[*]}
    do
        # only folders are accepted
        if [ -d /home/$user ];then
            echo "User '$user' found -> creating 'write-leds' service"
            sudo cp systemd/write-leds.service  /home/$user/.config/systemd/user/write-leds.service
            sudo chown -R $user /home/$user/.config/systemd/user/write-leds.service
        fi
    done

echo "Done! 'led-wayland' is installed"
echo "Now the LEDs should turn on automatically"
echo "To turn off LEDs (or turn on again) execute:"
echo "/opt/led-wayland/switching.sh"
