# 回刻 1.1.2 正式版构建

这组脚本构建已定版的 `io.yunsvoid.huike`（1.1.2 / 14）。`app/` 中原有的 Apktool 工程是历史源码；本流程以 SHA-256 锁定的早期 1.1.2 APK 为底包，保留其中其余代码和资源。底包没有随源码入库，仅凭这个 Git 仓库无法从零构建正式 APK。

使用 Python、JDK 17、Apktool 3.0.3、Android SDK build-tools 35.0.0、API 35 编译存根、Git 和原发布签名。三个脚本须在工作区 `测试临时/` 下各自的新目录执行，每个目录都放入正式 1.1.1 作为 `previous.apk`（核对证书）。脚本默认从源码位置定位回刻工作区；使用隔离检出时，可将环境变量 `HUIKE_WORKSPACE` 指向相同的回刻工作区。

1. `formal-ui/build.py`：把较早的 `安装包/1.1.2/Huike-1.1.2.apk` 复制为 `baseline.apk`（`9b08aafeaaa45dcb756c0edcb876f81a3cbd7a74bbcc5ab4ecaa0ed15e03ca11`）。编译关于浮层、玻璃编辑面板和录制提示源码，恢复原生关于页的浮点边距，避免 `SettingsActivity` 校验失败连带影响错误报告。输出 `signed.apk`，与正式初始候选的 ZIP 成员、DEX 完全一致；压缩容器字节可不同。录制提示回归入口为 `../TrialUiCaptureNoticeTest.java`，参数为 `../TrialUiCaptureNotice.java`。
2. `formal-update/build.py`：以上一步的 `signed.apk` 为新目录的 `baseline.apk`，或使用原签名正式初始候选（`3d6fa39871f2718741bc19a5e943970c0b26356f88a9f0660882eaaa6e1be977`）。修复正式更新器，接回首页自动检查、设置手动检查及原生回退入口。输出 `signed.apk`，预期 SHA-256 `0d1b0dfb0824196b776474cf70c18b2226c7aa48ee637f70cf8f3fc17ed9e434`。
3. `formal-identity/build.py`：以上一步的 `signed.apk` 为新目录的 `baseline.apk`。切换应用、资源及内部动作身份，应用新版专用更新渠道补丁。输出 `signed.apk`，预期 SHA-256 `e3beb0e65a79bb36155285ab38e9f86f304f266026829aa0119d5f0f62b616db`。同目录运行 `formal-identity/verify.py` 可复查清单、资源和 DEX 接线。

最终 APK 仅订阅 `version-io.yunsvoid.huike.json`，并校验清单的 `applicationId`；旧应用使用的 `version.json` 不能投放这个 APK。两个阶段的 `Bindings.java` 仅用于编译，实际执行的实现来自锁定底包；测试替身不入包。
