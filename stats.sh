#!/usr/bin/env bash
# Prints one line: cpu=<load%> temp=<C> gpu=<load%> ram=<load%>
# "--" means the value isn't available on this machine.

# --- CPU load (two samples of /proc/stat, 0.5s apart) ---
read -r _ u n s i io irq sirq st _ < /proc/stat
t1=$((u + n + s + i + io + irq + sirq + st)); i1=$((i + io))
sleep 0.5
read -r _ u n s i io irq sirq st _ < /proc/stat
t2=$((u + n + s + i + io + irq + sirq + st)); i2=$((i + io))
dt=$((t2 - t1)); di=$((i2 - i1))
if [ "$dt" -gt 0 ]; then cpu=$(( 100 * (dt - di) / dt )); else cpu="--"; fi

# --- RAM load (used = total - available) ---
ram=$(awk '/MemTotal/{t=$2} /MemAvailable/{a=$2} END{if(t>0) printf "%d", (t-a)*100/t; else print "--"}' /proc/meminfo)

# --- CPU temperature (Intel / AMD / ARM sensors) ---
temp="--"
for h in /sys/class/hwmon/hwmon*; do
  case "$(cat "$h/name" 2>/dev/null)" in
    k10temp|coretemp|zenpower|cpu_thermal)
      v=$(cat "$h/temp1_input" 2>/dev/null)
      if [ -n "$v" ]; then temp=$((v / 1000)); break; fi ;;
  esac
done
if [ "$temp" = "--" ] && [ -r /sys/class/thermal/thermal_zone0/temp ]; then
  temp=$(( $(cat /sys/class/thermal/thermal_zone0/temp) / 1000 ))
fi

# --- GPU load (NVIDIA via nvidia-smi, AMD via sysfs) ---
gpu=""
if command -v nvidia-smi >/dev/null 2>&1; then
  gpu=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null | head -n1 | tr -d ' ')
fi
if [ -z "$gpu" ]; then
  for f in /sys/class/drm/card*/device/gpu_busy_percent; do
    if [ -r "$f" ]; then gpu=$(cat "$f"); break; fi
  done
fi

# Intel iGPU: real render-engine load via intel_gpu_top
if [ -z "$gpu" ] && command -v intel_gpu_top >/dev/null 2>&1; then
  out=$(timeout -s INT 2 stdbuf -oL intel_gpu_top -J -s 500 2>/dev/null | tr -d ' \n\t\r')
  v=$(echo "$out" | grep -o '"Render/3D[^"]*":{"busy":[0-9][0-9.]*' | tail -n1 | grep -o '[0-9.]*$')
  [ -n "$v" ] && gpu=$(printf '%.0f' "$v")
fi

[ -z "$gpu" ] && gpu="--"


echo "cpu=$cpu temp=$temp gpu=$gpu ram=$ram"
