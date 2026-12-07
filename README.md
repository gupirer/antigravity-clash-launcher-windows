# Windows 上用 Clash 启动 Antigravity（反重力）

想关掉 Clash 的 TUN（虚拟网卡），又想让 Antigravity 走代理？这个启动器会在打开 Antigravity 时，把你电脑上的 Clash 代理地址交给它。Clash 仍然可以按现有规则决定哪些连接直连、哪些走节点。

**[下载 Windows 启动器 ZIP](https://github.com/gupirer/antigravity-clash-launcher-windows/archive/refs/heads/main.zip)** · [让 AI 帮我配置](#ai-setup) · [自己动手](#manual-setup) · [遇到问题](#help)

## 开始前需要什么

- **Windows 10 或 11（64 位）**，已安装 **Antigravity App**。在官方下载页选择 Windows 下的 Antigravity App；常见 Intel、AMD 电脑选 x64，ARM 电脑选 ARM64。[Antigravity 官方下载](https://antigravity.google/download)
- **能用的本机代理。** 打开 Clash Verge Rev，启用你自己的代理配置，确认有可用节点。启动包只负责连接本机代理，节点和账号由使用者准备。[Clash Verge Rev 官方下载](https://github.com/clash-verge-rev/clash-verge-rev/releases/latest)

<a id="ai-setup"></a>
## 方法一：把这段话发给 AI 助手

适合能在这台 Windows 电脑上下载文件、运行命令的助手。复制下面整段即可。

> 请用 https://github.com/gupirer/antigravity-clash-launcher-windows 帮我配置 Windows 版 Antigravity 启动器。先读仓库根目录的 SKILL.md，把启动器解压到桌面的独立文件夹，识别我的 Antigravity 路径和 Clash 端口，运行 --check。完成后告诉我检查结果、以后双击哪个文件，以及怎么验证登录。

<a id="manual-setup"></a>
## 方法二：自己动手，双击启动

1. **下载并解压。** 点上面的「下载 Windows 启动器 ZIP」。在“下载”文件夹右键 ZIP → **全部解压**，位置可以选桌面。打开解压后的文件夹，直到能看到 `Antigravity-Proxy.cmd` 和 `launcher.ps1`。这两个文件要放在一起。
2. **准备 Clash。** 打开 Clash Verge Rev，把运行模式选为「规则」。如果要验证关闭 TUN 的用法，把「虚拟网卡 / TUN」关掉，保持 Clash 运行。使用 Clash Verge Rev 默认配置位置时，启动器会自己读取端口。
3. **从新入口打开。** 如果 Antigravity 已经开着，先保存工作并完全退出。然后双击解压目录里的 **`Antigravity-Proxy.cmd`**。如果 Windows 隐藏了扩展名，找名称为 **Antigravity-Proxy**、类型为「Windows 命令脚本」的文件。
4. **登录并验证。** 在应用里点登录，在默认浏览器里用自己的 Google 账号授权，再回到 Antigravity。如果已经登录，可以直接发一条消息。**在 TUN 关闭时收到回复**，就验证了你这台电脑上这次对话可以正常使用。

以后先开 Clash，再双击同一个 `.cmd`。想在桌面只放一个图标，可以右键该文件 →「发送到」→「桌面快捷方式」；Windows 11 可能要先点「显示更多选项」。原文件夹要保留。

<a id="help"></a>
## 打不开时，先看哪一步

| 你看到的情况 | 怎么处理 |
| --- | --- |
| 黑窗口一闪，Antigravity 已打开 | 启动脚本已经完成。回到应用登录或发消息即可。 |
| 提示缺少 `launcher.ps1` | 对 ZIP 点「全部解压」，从解压后的文件夹双击 `.cmd`。如果刚把 `.cmd` 单独拖到桌面，把它放回 `.ps1` 旁边。 |
| 提示「应用已经运行」 | 保存当前工作，通过 Antigravity 的退出菜单完全退出；确认窗口关闭后再双击启动器。 |
| 提示「找不到 Antigravity.exe」 | 先确认装的是桌面 App。右键原应用快捷方式 →「属性」→「目标」，找到实际的 `Antigravity.exe` 路径，按下文填入。 |
| 提示「无法连接 127.0.0.1」 | 确认 Clash 正在运行。到 Clash 设置里查看 **HTTP 端口或混合端口（Mixed Port）**，与提示中的数字对照；有差异时按下文修改。 |
| 浏览器打不开 Google 授权页 | 浏览器有自己的联网设置。先用默认浏览器打开 Google 登录页；如果平时浏览器依赖系统代理，请核对它使用的代理。 |
| 浏览器已授权，应用仍然卡住 | 回到应用看看是否收到登录结果，再做下面的连接检查。若检查通过，在 Clash 的「连接」页重试并查看对应请求命中的规则、节点；账号提示请以应用显示为准。 |

### 只检查代理连接

打开**解压后的文件夹**，点文件资源管理器上方显示文件夹路径的地址栏，输入 `powershell` 并回车。在弹出的窗口里粘贴下面一行并回车。

```powershell
.\Antigravity-Proxy.cmd --check
```

你会看到脚本选用的端口、程序路径和检测结果。**`200/204`** 表示已通过该端口建立 HTTPS 隧道，Google 的测试地址返回了预期响应。账号授权和应用对话要在 Antigravity 里验证。如果检查失败，先核对端口，再检查节点和分流规则。

### 手动填写端口或程序路径

通常只在自动识别失败时需要。右键 `Antigravity-Proxy.cmd`，选「编辑」或「用记事本打开」。找到文件开头对应的示例行，删掉行首的 `rem `，填入**自己电脑**的值，保留引号，按 **Ctrl+S** 保存。只改需要的那一行。

| 如果你的情况是 | 改好的示例 |
| --- | --- |
| Clash 显示 HTTP 或混合端口为 7890 | `set "CLASH_PORT=7890"` |
| 应用安装在 D 盘这个位置 | `set "ANTIGRAVITY_APP=D:\Apps\Antigravity\Antigravity.exe"` |

双击重新启动即可。端口查找顺序为手动值 → Clash Verge Rev 的 `mixed-port` → 原启动包默认端口 `5666`。程序默认在 `%LOCALAPPDATA%\Programs\antigravity` 和 `%ProgramFiles%\Antigravity` 下查找。

## 原理与移除

启动器为新进程设置 `HTTP_PROXY`、`HTTPS_PROXY`、`ALL_PROXY`，并把 `--proxy-server=http://127.0.0.1:端口` 作为参数交给 Antigravity。支持这些设置的连接进入本机 Clash，再按当前规则分流。`NO_PROXY` 和启动参数中的绕过列表让回环地址可以直连。普通启动只检查本机端口，只有手动运行 `--check` 才会访问 Google 测试地址。

启动器使用当前用户权限，配置作用于这次启动的应用。要恢复平时的用法，退出应用后从原图标打开即可；要移除启动器，删除解压目录和自己创建的快捷方式。

本项目整理自我们日常使用的 Windows 启动脚本，端口检测与连通性验证参考了 [momoday 的 macOS 版本](https://github.com/momoday/antigravity-clash-launcher)。