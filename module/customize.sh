#!/system/bin/sh
. "$MODPATH/compat.sh" || abort "需要 HyperOS 4 且 Android 14 或更高版本"
set_perm_recursive "$MODPATH" 0 0 0755 0644
for f in boot-completed action restore; do
 set_perm "$MODPATH/$f.sh" 0 0 0755
done
ui_print "安装前检查小米视频彩铃接口"
CLASSPATH="$MODPATH/classes.dex" timeout 20 /system/bin/app_process /system/bin MiCrbt probe || abort "未能访问匹配的小米电话接口，请检查系统和电话服务"
ui_print "开机 5 秒后检查，只有明确开启时才调用关闭接口。点击操作可再次检查。卸载不会自动重新开启。"
