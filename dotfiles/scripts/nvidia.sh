#!/usr/bin/env zsh
DEV=/sys/bus/pci/devices/0000:01:00.0
STATE=$(<$DEV/power_state)
STATUS=$(<$DEV/power/runtime_status)
DRIVER=$(readlink $DEV/driver)
DRIVER=${DRIVER:t}

if [[ $DRIVER == vfio-pci ]]; then
  echo "󰍹 VM ($STATE $STATUS)"
  exit 0
fi

case $STATE in
  D0)
    echo " ($STATE $STATUS)"
    ;;
  D3cold)
    echo "󰤄 ($STATE $STATUS)"
    ;;
  *)
    echo "??? ($STATE ${DRIVER:-no driver})"
    ;;
esac
