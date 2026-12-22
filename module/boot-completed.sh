#!/system/bin/sh
MODDIR=${0%/*}
sleep 30
[ -d "$MODDIR" ] && sh "$MODDIR/action.sh" boot
