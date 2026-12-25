<p align="center"><img src="app/res/drawable-nodpi/ic_launcher.jpg" width="112" alt="回刻应用图标"></p>
<h1 align="center">回刻 · Huike</h1>
<p align="center"><b>回看刚才，留下那一刻。</b></p>
<p align="center">
  <a href="https://github.com/YunsVoid/huike/releases/latest"><img alt="最新发布" src="https://img.shields.io/github/v/release/YunsVoid/huike?label=下载&color=8267ba"></a>
  <img alt="Android 8.0 及以上" src="https://img.shields.io/badge/Android-8.0%2B-37856b">
  <a href="LICENSE"><img alt="GPL-3.0-only" src="https://img.shields.io/badge/License-GPL--3.0--only-b5557a"></a>
</p>
<p align="center"><a href="https://github.com/YunsVoid/huike/releases">版本下载</a> · <a href="#快速上手">快速上手</a> · <a href="announcement.json">应用公告</a> · <a href="#本地构建">本地构建</a> · <a href="https://github.com/YunsVoid/huike/issues">反馈问题</a></p>

回刻是一款 Android 游戏回录工具，原名「游戏回录」。开局前启动回录，应用会循环缓存最近一段画面。打出精彩操作后，点一下悬浮球，就能把刚才那段保存到回放库。

## 功能亮点

- **随时回看**：设置回录时长、分辨率和帧率。保存后可以继续游戏，结束后再去回放库查看片段。
- **快速短片**：可选择单击或双击保存。长按悬浮球调出短片按钮，默认保存最近 60 秒，时长可调。实际片段长度取决于已缓存的内容。
- **按游戏分类**：开启「使用情况访问」后，保存时尝试识别最近使用的游戏。自定义名称优先，无法确定名称时归入「未分类」。修改名称只影响新片段。
- **个性化外观**：自选背景与主题色，切换轻玻璃或通透玻璃，调整悬浮球和保存气泡的大小。

## 快速上手

1. 从 [GitHub Releases](https://github.com/YunsVoid/huike/releases/latest) 下载签名 APK。已安装 1.0.4 或 1.1.0 的用户可在「设置 → 关于 → 检查更新」选择站点 1，无需先卸载。
2. 打开「录制设置」，选择时长、画质和音源。开始回录时，确认 Android 的屏幕捕获提示。
3. 如需在游戏中操作悬浮球，允许应用显示在其他应用上层。使用麦克风时还需授权录音。
4. 切回游戏，等画面进入缓存后点击悬浮球保存。首次使用建议先录一小段，检查声音和画面。

## 1.1.0 更新 · 2026-12-26

从本版起，应用优先读取本仓库的 [公告](announcement.json) 和 [版本信息](version.json)。旧版用户升级后即可切换到新地址。此前的版本保留在[历史下载页](https://github.com/YunsVoid/game-replay-updates/releases)。

「游戏回录」更名为「回刻」，更新图标和默认背景，重新整理外观设置。移除性能悬浮窗及其后台采样服务，保留回录悬浮球、游戏提醒和录制帧率设置。

## 本地构建

本仓库提供 1.1.0 修改版的 Apktool 工程。使用 Java 21 和 [Apktool 3.0.3](https://github.com/iBotPeaches/Apktool/releases/tag/v3.0.3)，在仓库根目录运行：

```sh
java -jar apktool_3.0.3.jar b app -o huike-unsigned.apk
```

安装前用 Android SDK Build Tools 的 `zipalign` 对齐，再通过 `apksigner` 使用自己的密钥签名。自签名构建无法覆盖官方签名版本，建议用独立测试设备安装。

## 许可证

本项目自有代码采用 [GNU GPL v3.0 only](LICENSE)。分发修改版时请保留版权和许可声明，注明修改及日期，并按许可证要求提供对应源码。第三方素材的授权范围以各自权利人的许可为准。
