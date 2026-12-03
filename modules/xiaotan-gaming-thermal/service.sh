#!/system/bin/sh
MODDIR=${0%/*}
BIN="$MODDIR/bin/thermalctl"
DATA="/data/adb/xiaotan_gaming_thermal"
TAG="XiaotanGamingThermal"

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 2
done

# Joyose may initialize after sys.boot_completed.
count=0
while [ ! -f /data/data/com.xiaomi.joyose/databases/SmartP.db ] && [ "$count" -lt 60 ]; do
  sleep 2
  count=$((count + 1))
done

if [ ! -f /data/data/com.xiaomi.joyose/databases/SmartP.db ]; then
  log -t "$TAG" "SmartP.db not found; skipping Joyose modification"
  exit 0
fi

while [ -d "$MODDIR" ]; do
  # thermalctl checks the manager's disable/remove marker and restores the
  # original Joyose row instead of applying the tweak when either marker exists.
  "$BIN" joyose apply >> "$DATA/module.log" 2>&1
  if [ -f "$MODDIR/disable" ] || [ -f "$MODDIR/remove" ]; then
    log -t "$TAG" "Module disabled/removed; requested stock Joyose restore"
    exit 0
  fi
  sleep 60
done

exit 0
