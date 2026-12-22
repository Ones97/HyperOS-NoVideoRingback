#!/system/bin/sh
cd "${0%/*}" || exit 1
. ./compat.sh || exit 1
[ -f disable ] || { echo "请先停用模块"; exit 1; }
CLASSPATH="$PWD/classes.dex" timeout 20 /system/bin/app_process /system/bin MiCrbt restore || exit 1
settings get global button_crbt_mode
