#!/bin/sh

prefix="/usr"
exec_prefix="${prefix}"
xrdb="xrdb"
xinitdir="/etc/X11/xinit"
xmodmap="xmodmap"

userresources="$HOME/.Xresources"
usermodmap="$HOME/.Xmodmap"
sysresources="$xinitdir/.Xresources"
sysmodmap="$xinitdir/.Xmodmap"

# merge in defaults and keymaps

if [ -f "$sysresources" ]; then
    if [ -x /usr/bin/cpp ] ; then
        "$xrdb" -merge "$sysresources"
    else
        "$xrdb" -nocpp -merge "$sysresources"
    fi
fi

if [ -f "$sysmodmap" ]; then
    "$xmodmap" "$sysmodmap"
fi

if [ -f "$userresources" ]; then
    if [ -x /usr/bin/cpp ] ; then
        "$xrdb" -merge "$userresources"
    else
        "$xrdb" -nocpp -merge "$userresources"
    fi
fi

if [ -f "$usermodmap" ]; then
    "$xmodmap" "$usermodmap"
fi

if [ -d "$xinitdir"/xinitrc.d ] ; then
	for f in "$xinitdir/xinitrc.d"/?*.sh ; do
		[ -x "$f" ] && . "$f"
	done
	unset f
fi

# Keyboard delay and repeat rate
xset r rate 300 50

xset -b #disable bell

# When Caps Lock is pressed by itself, it acts as Escape
# When pressed with another key, it acts as Super

setxkbmap -layout us,de \
    -option grp:alt_shift_toggle \
    -option caps:super

xcape -e 'Super_L=Escape' &

# Set wallpaper
xwallpaper --zoom ~/Pictures/Wallpapers/landscapes/mountains.jpg

# NetworkManager applet
nm-applet &

# Password manager
keepassxc &

# Compositor
picom -b

# statusbar
dwmblocks &

# dwm status bar
#while true
#do
#    VOL="[VOL $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d%%", $2 * 100'})]"
#    TIME="[$(date "+%a %d.%m.%Y | %T")]"
#    BAT="[BAT $(cat /sys/class/power_supply/BAT0/capacity)%]"
#    TEMP="[TEMP $(sed 's/000$/°C/' /sys/class/thermal/thermal_zone0/temp)]"
#    #MEM="[MEM $(free -h | awk '(NR==2){ print $4 }')]"
#    #KB="[$(setxkbmap -query | awk '/layout/{ print $2 }')]"
#
#    xsetroot -name "$TEMP $VOL $BAT $TIME"
#    sleep 5s
#done &

while true; do
    dwm >/dev/null 2>&1
done

exec dwm
