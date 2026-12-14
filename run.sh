#!/bin/bash
# B850M D3HP (it8689) headers: CPU_FAN, CPU_OPT, SYS_FAN1, FAN2_PUMP.
# Pump is wired to CPU_OPT; the radiator fans go through the AIO hub and
# do not report tach to the motherboard. Header-to-fanN mapping varies by
# board, so let coolerkitty pick the first fan channel that is spinning.
for h in /sys/class/hwmon/hwmon*; do [ "$(cat "$h/name" 2>/dev/null)" = it8689 ] && H=$h; done
ARGS=()
[ -n "$H" ] && ARGS=(--rpm-path "$H" --pump-rpm-path "$H")
exec /usr/bin/python3 "$(dirname "$0")/coolerkitty.py" --interval 1 --smooth 0.5 --ghz-smooth 0.1 "${ARGS[@]}"
