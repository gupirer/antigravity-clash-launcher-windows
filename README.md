# Antigravity 单应用 Clash 启动器 · Windows

把我们日常使用的 Windows `.cmd` 启动脚本整理成一个可分享的包。双击后，脚本让 Antigravity 通过本机的 HTTP 代理联网。可以关闭 Clash Verge Rev 的 TUN，保留已有的规则模式。流量到达 Clash 后，具体出口由当前规则决定。

## 开始使用

1. 在 Windows 10 或 11 上安装 [Google Antigravity App](https://antigravity.google/download)，并打开已配置好可用节点的 Clash Verge Rev。点登录时使用自己的账号。
2. 在本仓库点 **Code → Download ZIP**，右键压缩包选“全部解压”。保持 `Antigravity-Proxy.cmd` 和 `launcher.ps1` 在同一文件夹。
3. 在 Clash 里选择“规则”，按需关闭 TUN。保存工作并完全退出已打开的 Antigravity。
4. 双击 **Antigravity-Proxy.cmd**。在应用里点登录，用默认浏览器完成授权并返回。今后也从这个脚本启动。

## 如何确定端口和程序位置

脚本每次启动都会依次尝试手动指定的 `CLASH_PORT`、Clash Verge Rev 生效配置的 `mixed-port`、原启动包默认端口 `5666`。默认在当前用户的 `%LOCALAPPDATA%\Programs\antigravity` 和系统的 `%ProgramFiles%\Antigravity` 下查找 `Antigravity.exe`。

若使用其他 HTTP 代理或自定义安装位置，右键用记事本打开 `Antigravity-Proxy.cmd`，找到对应的示例，删除行首的 `rem ` 并改成实际值。只改需要覆盖的那一项。

```bat
set "CLASH_PORT=7890"
set "ANTIGRAVITY_APP=D:\Apps\Antigravity\Antigravity.exe"
```

## 检查连接

在解压目录打开 PowerShell，运行以下命令。它会显示选用的端口和程序路径，并用 Windows 自带的 curl 通过该端口访问 Google。

```powershell
.\Antigravity-Proxy.cmd --check
```

看到 `200/204` 表示本机代理建立了 HTTPS 隧道，Google 测试地址返回了预期响应。端到端验证可以在 TUN 关闭时登录应用，发送一条消息，并在 Clash 的“连接”页对照目标和命中规则。如果卡在浏览器授权页，请单独检查默认浏览器能否打开 Google 登录页。

## 为什么能工作

启动器给新进程设置 `HTTP_PROXY`、`HTTPS_PROXY`、`ALL_PROXY` 和 `NO_PROXY`，再通过 `--proxy-server=http://127.0.0.1:<端口>` 把代理传给应用网络层。绕过列表包含本机回环地址和简单主机名。不同组件对代理设置的支持有所不同。

正常启动只检查本机端口能否连接。显式运行 `--check` 才发起 Google 测试请求。检测到当前 Windows 会话已有同名进程时，脚本提示手动退出，避免新参数落空。整个过程使用当前用户权限。启动器的 PowerShell 参数只作用于此次子进程。删除解压目录即可移除启动器。

本项目延续已有的 Windows 启动包，端口检测和连通性验证参考了 [momoday 的 macOS 版本](https://github.com/momoday/antigravity-clash-launcher)。本仓库提供独立的 Windows 实现。
