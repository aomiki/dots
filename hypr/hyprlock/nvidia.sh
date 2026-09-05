#!/bin/bash

nv_state=$(cat /sys/bus/pci/devices/$(cat gpuid)/power/runtime_status)

nv_state_icon=""
case "$nv_state" in
    "suspended")
        nv_state_icon="<span foreground='#C41E3A'>󰙧</span>" ;;
    "resuming")
        nv_state_icon="<span foreground='orange'>󱥸</span>" ;;
    "suspending")
        nv_state_icon="<span foreground='orange'>󱥸</span>" ;;
    "active")
        nv_state_icon="<span foreground='#77B900'>󰥱</span>" ;;
esac

echo "${nv_state_icon}"
