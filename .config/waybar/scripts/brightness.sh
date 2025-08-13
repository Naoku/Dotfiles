# Options
up='  Brightness Up'
down='  Brightness Down'
hun='  Brightness 100%'

# Pass variables to rofi dmenu
run_rofi() {
	echo -e "$up\n$down\n$hun" | rofi -dmenu
}

# Actions
chosen="$(run_rofi)"
case ${chosen} in
    $up)
    brillo -A 5
    dunstify -a "changebrightness" -u low -r -420691 -h int:value:"$(brillo)" "Brightness $(brillo)%" -t 2000
        ;;
    $down)
		brillo -U 5
    dunstify -a "changebrightness" -u low -r -420691 -h int:value:"$(brillo)" "Brightness $(brillo)%" -t 2000
        ;;
    $hun)
    brillo -A 100
    dunstify -a "changebrightness" -u low -r -420691 -h int:value:"$(brillo)" "Brightness $(brillo)%" -t 2000
esac
