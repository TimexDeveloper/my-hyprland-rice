#!/bin/bash

# Настройки
LOW_BATTERY=20
CRITICAL_BATTERY=10

while true; do
    BATTERY_LEVEL=$(cat /sys/class/power_supply/BAT0/capacity)
    BATTERY_STATUS=$(cat /sys/class/power_supply/BAT0/status)

    if [ "$BATTERY_STATUS" = "Discharging" ]; then
        if [ "$BATTERY_LEVEL" -le "$CRITICAL_BATTERY" ]; then
            notify-send -u critical "КРИТИЧЕСКИЙ ЗАРЯД" "Уровень батареи: $BATTERY_LEVEL%. Подключите зарядку!" -i battery-empty
        elif [ "$BATTERY_LEVEL" -le "$LOW_BATTERY" ]; then
            notify-send -u normal "Низкий заряд" "Батарея садится: $BATTERY_LEVEL%" -i battery-low
        fi
    fi
    sleep 60
done
