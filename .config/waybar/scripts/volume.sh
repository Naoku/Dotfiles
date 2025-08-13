# Options
up='   Volume Up'
down='   Volume Down'
mute='󰝟   Volume Mute'

# Pass variables to rofi dmenu
run_rofi() {
	echo -e "$up\n$down\n$mute" | rofi -dmenu
}

# Actions
chosen="$(run_rofi)"
case ${chosen} in
    $up)
    wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%+ --limit 1
    volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) && volume="${volume##*.}"
    dunstify -a "changevolume" -u low -r -420692 -h int:value:"$volume" "Volume $volume%" -t 2000
        ;;
    $down)
    wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%- --limit 1
    volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) && volume="${volume##*.}"
    dunstify -a "changevolume" -u low -r -420692 -h int:value:"$volume" "Volume $volume%" -t 2000
        ;;
    $mute)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) && volume="${volume##*.}"
    dunstify -a "changevolume" -u low -r -420692 -h int:value:"$volume" "Volume $volume%" -t 2000
esac
