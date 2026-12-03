SKIPUNZIP=0

ui_print " "
ui_print "  Xiaotan Gaming Thermal"
ui_print "  Joyose FPS thermal policy only"
ui_print "  ------------------------------"

if [ "$ARCH" != "arm64" ]; then
  abort "This module requires arm64."
fi

if ! pm path com.xiaomi.joyose >/dev/null 2>&1; then
  abort "Xiaomi Joyose was not found. No changes were made."
fi

if [ ! -f /data/data/com.xiaomi.joyose/databases/SmartP.db ]; then
  abort "Joyose SmartP.db was not found. Open Game Turbo once, then retry."
fi

if [ "$(getprop ro.product.device)" != "aurora" ]; then
  ui_print "  WARNING: This build is primarily tested on Xiaomi 14 Ultra (aurora)."
  ui_print "  Compatibility with other devices is not guaranteed."
fi

set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/bin/thermalctl" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755

mkdir -p /data/adb/xiaotan_gaming_thermal
if [ ! -f /data/adb/xiaotan_gaming_thermal/config.json ]; then
  cp "$MODPATH/config.json" /data/adb/xiaotan_gaming_thermal/config.json
  chmod 0600 /data/adb/xiaotan_gaming_thermal/config.json
fi

ui_print "  Install files staged. Joyose policy applies after reboot."
ui_print "  CPU frequency and mi_thermald protections are not modified."
ui_print " "
