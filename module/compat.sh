#!/system/bin/sh
version=$(getprop ro.mi.os.version.name)
code=$(getprop ro.mi.os.version.code)
inc=$(getprop ro.build.version.incremental)
case "$version:$code:$inc" in
  OS4.*:*|*:4:*|*:*:OS4.*) ;;
  *) echo "需要 HyperOS 4，当前 $version / $inc"; return 1 ;;
esac
sdk=$(getprop ro.build.version.sdk)
case "$sdk" in ''|*[!0-9]*) return 1 ;; esac
[ "$sdk" -ge 34 ] || return 1
return 0
