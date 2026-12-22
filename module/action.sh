#!/system/bin/sh
cd "${0%/*}" || exit 1
umask 077
[ ! -e disable ] && [ ! -e remove ] || exit 1
. ./compat.sh || exit 1

# Serialize boot and manual checks. The kernel releases this lock on exit.
exec 9>.crbt.lock || exit 1
flock -n 9 || { echo "未获得操作锁，本次跳过"; exit 1; }
if [ "$1" != boot ] && [ -s result.log ]; then
 echo "上次运行"
 cat result.log
fi

read_state() {
 state=$(timeout 5 settings get global button_crbt_mode 2>&1) || return 1
 case "$state" in 0|1) return 0 ;; *) return 1 ;; esac
}

# Only an unknown initial read (3) can be retried at boot.
apply_if_needed() {
 if ! read_state; then
  echo "视频彩铃状态未知，未调用电话服务"
  return 3
 fi
 if [ "$state" = 0 ]; then
  echo "系统开关已关闭，未调用电话服务"
  return 0
 fi
 [ ! -e disable ] && [ ! -e remove ] || return 1
 echo "系统开关已开启，尝试关闭视频彩铃"
 if ! CLASSPATH="$PWD/classes.dex" timeout 20 /system/bin/app_process /system/bin MiCrbt off; then
  echo "电话接口调用失败，结果未知，不自动重试"
  return 1
 fi
 sleep 2
 if ! read_state; then
  echo "调用后状态未知，不自动重试"
  return 2
 fi
 if [ "$state" != 0 ]; then
  echo "系统开关仍为开启，不自动重试"
  return 2
 fi
 echo "系统开关已关闭，请实拨验证"
}

echo "本次运行"
apply_if_needed > "result.$$" 2>&1
rc=$?
mv -f "result.$$" result.log || exit 1
cat result.log
exit "$rc"
