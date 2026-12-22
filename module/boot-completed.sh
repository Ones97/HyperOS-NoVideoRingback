#!/system/bin/sh
MODDIR=${0%/*}
for delay in 5 8 12; do
    sleep "$delay"
    [ -d "$MODDIR" ] && [ ! -e "$MODDIR/disable" ] && [ ! -e "$MODDIR/remove" ] || exit 0
    sh "$MODDIR/action.sh" boot && exit 0
done
exit 1
