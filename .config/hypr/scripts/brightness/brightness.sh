script=$1
value=$2

notify() {
    brightness=$(brillo) 
    dunstify -a "changebrightness" -u low -r 420691 -h int:value:"$brightness" "Brightness $brightness%" -t 2000
    exit 1
}

if [[ "$value" == "" ]]; then
    echo "u forgot value :skull:"
elif [[ "$script" == "-up" ]]; then
    echo "Increasing volume by $value"
    brillo -A $value
    notify
elif [[ "$script" == "-down" ]]; then
    echo "Decreasing volume by $value"
    brillo -U $value
    notify
else
    echo "Unknown command: $script"
    echo "Usage: $0 [-up|down] value"
    exit 1
fi
