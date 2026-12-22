#!/system/bin/sh
cd "${0%/*}" || exit 1
umask 077
if [ "$1" != boot ] && [ -s result.log ]; then
 echo "上次运行"
 cat result.log
fi
[ ! -e disable ] && [ ! -e remove ] || exit 1
. ./compat.sh || exit 1
echo "本次运行"
(
 echo "调用前 $(settings get global button_crbt_mode)"
 CLASSPATH="$PWD/classes.dex" timeout 20 /system/bin/app_process /system/bin MiCrbt off
 rc=$?
 sleep 2
 state=$(settings get global button_crbt_mode)
 echo "调用返回码 $rc，系统开关 $state"
 if [ "$rc" != 0 ]; then
  echo "电话接口调用失败，即使开关为 0 也无法确认基带状态"
  exit 1
 fi
 if [ "$state" != 0 ]; then
  echo "系统开关未确认"
  exit 2
 fi
 echo "电话服务调用成功，开关为关闭。请实拨验证"
) > "result.$$" 2>&1
rc=$?
mv -f "result.$$" result.log
cat result.log
exit "$rc"
