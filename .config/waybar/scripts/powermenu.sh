# Options
shutdown='  Shutdown'
sleep='󰒲  Sleep'
reboot='  Reboot'
lock='  Lock'
exithyprland='  Exit Hyprland'

# Pass variables to rofi dmenu
run_rofi() {
	echo -e "$shutdown\n$sleep\n$reboot\n$lock\n$exithyprland" | rofi -dmenu
}

# Actions
chosen="$(run_rofi)"
case ${chosen} in
    $shutdown)
    systemctl poweroff
        ;;
    $sleep)
    systemctl suspend
        ;;
    $reboot)
		systemctl reboot
        ;;
    $lock)
    hyprlock
        ;;
    $exithyprland)
    hyprctl dispatch exit
        ;;
esac
