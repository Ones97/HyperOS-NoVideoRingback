# HyperOS 4 视频彩铃关闭

用 KernelSU 在手机拨号等待时关闭运营商视频彩铃。只需要安装一个 ZIP，无需 LSPosed 或 Zygisk。模块不退订运营商业务，也不处理普通音频彩铃。

## 兼容性

适用于 HyperOS 4，Android 14 及以上。安装时检查小米电话服务和方法签名，接口缺失会停止安装。不同地区、基带和运营商的实际播放效果可能不同。

| 设备 | 验证进度 |
| --- | --- |
| REDMI K90 Pro Max · HyperOS 4.0.8.0 | 用户实拨确认有效 |
| 小米 14 · HyperOS 4.0.2.0 | 用户实拨确认有效 |
| 其他机型 | 按接口判断，尚未实测 |

以上反馈确认了关闭视频彩铃的效果。v0.4.1 沿用相同的电话接口，新增的启动时序已通过模拟测试，尚未在这两台手机上实测计时。

## 安装与验证

1. 下载 Releases 中的 HyperOS-NoVideoRingback-v0.4.1.zip。
2. 在 KernelSU 管理器中从本地安装，重启。系统启动完成后 5 秒首次执行。失败时先等 8 秒再试，如仍失败，等 12 秒做最后一次尝试。成功后立即退出。
3. 拨打之前会播放视频的号码。若仍播放，点击模块的操作按钮查看上次结果并重新应用。

模块用 app_process 调用 miui.radio.extphone 的 IMiuiTelephony.setCrbtDisable(true)，随后检查全局设置 button_crbt_mode。返回码 0 且开关为 0 表示系统接受了设置，实际效果以拨号为准。模块不常驻，系统重置开关后可手动重试。

## 恢复

停用或卸载只会停止自动应用。若要重新开启视频彩铃，请先停用模块，然后在开发者选项的蜂窝网络调试页面关掉“关闭视频彩铃”。若该选项不可见，可在卸载前用 root 终端执行以下命令，明确开启视频彩铃。

```sh
sh /data/adb/modules/ones_video_ringback/restore.sh
```

## 从源码构建

安装 Python 3、JDK 17 或更高版本和 Android SDK（platforms 35、build-tools 36.0.0）。设置 ANDROID_HOME 指向 SDK 目录，在项目根目录运行 `python build.py`。脚本会生成 ZIP 并输出 SHA-256。
