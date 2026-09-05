#!/bin/bash

bat_capacity=$(cat /sys/class/power_supply/BAT0/capacity)
bat_power=$(cat /sys/class/power_supply/BAT0/power_now)
bat_stat=$(cat /sys/class/power_supply/BAT0/status)
bat_stat_icon=""

case "$bat_stat" in
    "Full")
        bat_stat_icon="🔌" ;;
    "Plugged")
        bat_stat_icon="🔌" ;;

    "Charging")
        bat_stat_icon="⚡" ;;

    "Not_charging")
        bat_stat_icon="🫧" ;;

    "Discharging")
        bat_stat_icon="🫧" ;;
esac

bat_power_watt=$(echo "scale=2 ; $bat_power / 1000000" | bc)


echo "<b>${bat_power_watt}W $bat_capacity% $bat_stat_icon</b>"
