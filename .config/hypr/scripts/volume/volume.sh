script=$1
value=$2

notify() {
    volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) 
    volume="${volume##*.}"
    dunstify -a "changevolume" -u low -r 420692 -h int:value:"$volume" "Volume $volume%" -t 2000
    exit 1
}

if [[ "$value" == "" ]]; then
    echo "u forgot value :skull:"
elif [[ "$script" == "-up" ]]; then
    echo "Increasing volume by $value"
    wpctl set-volume @DEFAULT_AUDIO_SINK@ $value%+ --limit 1
    notify
elif [[ "$script" == "-down" ]]; then
    echo "Decreasing volume by $value"
    wpctl set-volume @DEFAULT_AUDIO_SINK@ $value%- --limit 1
    notify
else
    echo "Unknown command: $script"
    echo "Usage: $0 [-up|down] value"
    exit 1
fi


#wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%+ --limit 1 && volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) && volume1="${volume##*.}" && dunstify -a "changevolume" -u low -r 420692 -h int:value:"$volume1" "Volume $volume1%" -t 2000
#wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%- --limit 1 && volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) && volume1="${volume##*.}" && dunstify -a "changevolume" -u low -r 420692 -h int:value:"$volume1" "Volume $volume1%" -t 2000
