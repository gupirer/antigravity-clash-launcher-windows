---
name: antigravity-clash-launcher-windows
description: 在 Windows 上为已安装的 Antigravity App 配置、启动或排查本仓库的单应用 Clash 代理启动器。适用于关闭 TUN 使用规则分流、查找混合端口或验证代理连通性的请求。
---

# 在 Windows 配置 Antigravity 启动器

以本文件所在目录为基准使用同级的 `Antigravity-Proxy.cmd` 和 `launcher.ps1`。用户只提供仓库链接时，获取 [完整 ZIP](https://github.com/gupirer/antigravity-clash-launcher-windows/archive/refs/heads/main.zip)，解压到用户指定的目录。需要桌面入口时，保留两个脚本在同一稳定目录，可为 `.cmd` 创建快捷方式。已有一份能用的启动器时，先核对其位置与手动设置。只请求分析或排查时，按所需范围检查。

## 配置并检查

1. 确认在目标 Windows 电脑上操作。启动器依赖已安装的 Antigravity App 和正在运行的本机 HTTP 或混合代理。缺少应用、节点或启动前提时，告诉用户缺哪一项；官方下载入口在同级 [README.md](README.md)。
2. 在解压后的脚本目录运行 `.\Antigravity-Proxy.cmd --check`。这个入口和双击启动使用相同的路径与端口解析，检查模式可以在应用已打开时运行。Clash Verge Rev 默认读取当前用户生效配置的顶层 `mixed-port`，缺失时回退为 `5666`。诊断中只需显示端口与来源。
3. 自动识别失败时，从原快捷方式的目标确定实际 exe，从客户端设置确定实际 HTTP 或混合端口。可先在当前 PowerShell 会话设置 `$env:ANTIGRAVITY_APP` 或 `$env:CLASH_PORT` 再运行检查。在用户要求长期配置时，把已验证的值写入用户本地副本的 `.cmd` 对应示例行，随后在**没有临时覆盖值**的新会话中复核。保留其他已有配置。
4. 检查的退出码为 0 且显示 `200/204` 时，报告“通过本机代理访问 Google 成功”。失败时依据输出分别排查应用路径、本机端口和上游连通性。默认浏览器的 Google 授权页打不开时，单独检查浏览器的联网设置。

## 启动与交付

用户请求启动时，使用同级 `.cmd` 入口。若提示已有进程，引导用户保存工作并正常退出，再重新启动；测试连接可继续使用 `--check`。TUN 开关、系统代理、DNS 和分流规则由 Clash 或用户管理，设置单应用启动器无需改写这些配置。

交付时给出用户下次要双击的文件或快捷方式的**实际完整路径**，说明所用端口和已验证的步骤。要核实应用全流程，让用户在 TUN 关闭的目标环境中自行完成账号授权，并发一条消息；根据实际观察报告是否收到回复。账号信息与订阅内容无需收集。