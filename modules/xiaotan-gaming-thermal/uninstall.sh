#!/system/bin/sh
MODDIR=${0%/*}
BIN="$MODDIR/bin/thermalctl"

if [ -x "$BIN" ]; then
  "$BIN" joyose restore >/dev/null 2>&1
fi

rm -rf /data/adb/xiaotan_gaming_thermal
