#!/system/bin/sh
# Re-apply the tested HyperOS game speed properties after Android boot.
# Keep this script intentionally small: no CPU/GPU/thermal modifications.

MODDIR=${0%/*}
TAG="XiaotanGameSpeed"

# Wait briefly for Android property service / framework boot.
count=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$count" -lt 60 ]; do
  sleep 2
  count=$((count + 1))
done

setprop debug.game.video.support true
setprop debug.game.video.speed true

support="$(getprop debug.game.video.support)"
speed="$(getprop debug.game.video.speed)"

if [ "$support" = "true" ] && [ "$speed" = "true" ]; then
  log -t "$TAG" "HyperOS game speed properties enabled"
else
  log -t "$TAG" "Failed to apply properties: support=$support speed=$speed"
fi

exit 0
