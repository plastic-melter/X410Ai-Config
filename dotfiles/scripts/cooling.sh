#!/usr/bin/env zsh
# cooling.sh: waybar module. Collapsed: CPU package temp. Expanded (click): + fan level + RPM.
STATE_FILE="${XDG_RUNTIME_DIR:-/tmp}/cooling_expanded"

if [[ "$1" == "toggle" ]]; then
  [[ -f "$STATE_FILE" ]] && rm "$STATE_FILE" || touch "$STATE_FILE"
  exit 0
fi

# Find hwmon devices by name instead of hardcoding hwmonN (numbering changes between boots)
for h in /sys/class/hwmon/hwmon*; do
  case $(<$h/name) in
    coretemp) CORETEMP=$h ;;  # Intel CPU temps; temp1 = "Package id 0"
    thinkpad) TPHWMON=$h ;;   # thinkpad_acpi: fan*_input in RPM
  esac
done

CPUTEMP=$(( $(<$CORETEMP/temp1_input) / 1000 ))   # millidegrees C -> C

if [[ ! -f "$STATE_FILE" ]]; then
  echo -n "${CPUTEMP}°"
  exit 0
fi

# Average every fan that reports (P14s boards may expose fan1 and fan2)
integer sum=0 n=0
for f in $TPHWMON/fan*_input(N); do
  (( sum += $(<$f), n++ ))
done
FAN_AVG=$(( n ? sum / n : 0 ))

# /proc/acpi/ibm/fan has a line like "level:  3" (or auto / disengaged = full-speed)
FAN_LEVEL=$(awk '/^level:/ {print $2}' /proc/acpi/ibm/fan)
[[ $FAN_LEVEL == disengaged ]] && FAN_LEVEL=max

echo -n "${CPUTEMP}° (L${FAN_LEVEL}) ${FAN_AVG}rpm"
