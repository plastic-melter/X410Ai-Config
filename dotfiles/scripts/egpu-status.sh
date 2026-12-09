#!/usr/bin/env zsh
# egpu-status.sh: waybar JSON for a Thunderbolt eGPU (AMD or NVIDIA); not wired into waybar yet.
# A TB eGPU = display-class PCI device the kernel marks "removable" (behind an external-facing port).
for d in /sys/bus/pci/devices/*(N); do
  [[ $(<$d/class) == 0x03* && -r $d/removable && $(<$d/removable) == removable ]] && { DEV=$d; break }
done

if [[ -z $DEV ]]; then
  echo '{"text": "󱃓  eGPU", "class": "absent"}'
  exit
fi

DRIVER=${$(readlink -f $DEV/driver 2>/dev/null):t}   # :t = basename (zsh modifier)
case $DRIVER in
  vfio-pci)
    echo '{"text": "󰯮 VM", "class": "vm"}' ;;
  amdgpu)
    BUSY=$(cat $DEV/gpu_busy_percent 2>/dev/null) || BUSY="?"
    sensors=( $DEV/hwmon/hwmon*/temp1_input(N) )   # (N): empty array if no match
    TEMP=0
    (( $#sensors )) && TEMP=$(( $(<$sensors[1]) / 1000 ))   # millidegrees -> C
    echo "{\"text\": \"󰹑  ${BUSY}% ${TEMP}°C\", \"class\": \"host\"}" ;;
  nvidia)
    # nvidia-smi wakes the GPU; fine for a desk-powered eGPU, don't point this at the internal dGPU
    read BUSY TEMP < <(nvidia-smi --id=${DEV:t} --query-gpu=utilization.gpu,temperature.gpu \
                         --format=csv,noheader,nounits | tr -d ,)
    echo "{\"text\": \"󰹑  ${BUSY}% ${TEMP}°C\", \"class\": \"host\"}" ;;
  *)
    echo "{\"text\": \"󰹑  ${DRIVER:-no driver}\", \"class\": \"unknown\"}" ;;
esac
