[CmdletBinding()]
param([ValidateSet('Launch', 'Check')][string]$Action = 'Launch')

$ErrorActionPreference = 'Stop'

function Find-App {
    if ($env:ANTIGRAVITY_APP) {
        $paths = @($env:ANTIGRAVITY_APP)
    } else {
        $paths = @(
            (Join-Path $env:LOCALAPPDATA 'Programs\antigravity\Antigravity.exe')
            (Join-Path $env:ProgramFiles 'Antigravity\Antigravity.exe')
        )
    }
    foreach ($path in $paths) {
        if ([IO.Path]::GetExtension($path) -eq '.exe' -and (Test-Path -LiteralPath $path -PathType Leaf)) {
            return (Get-Item -LiteralPath $path).FullName
        }
    }
    throw '找不到 Antigravity.exe。请在启动脚本中设置 ANTIGRAVITY_APP，填入程序的完整路径。'
}

function Find-ProxyPort {
    $value = $env:CLASH_PORT
    $source = 'CLASH_PORT'
    if (-not $value) {
        $path = Join-Path $env:APPDATA 'io.github.clash-verge-rev.clash-verge-rev\clash-verge.yaml'
        $entry = $null
        if (Test-Path -LiteralPath $path -PathType Leaf) {
            $entry = Select-String -LiteralPath $path -Pattern '^mixed-port\s*:\s*([^#]+)' | Select-Object -First 1
        }
        if ($entry) {
            $value = $entry.Matches[0].Groups[1].Value.Trim()
            $source = 'Clash Verge Rev mixed-port'
        } else {
            $value = '5666'
            $source = '原启动包默认值，可通过 CLASH_PORT 更改'
        }
    }
    if ($value -notmatch '^\d{1,5}$' -or [int]$value -lt 1 -or [int]$value -gt 65535) {
        throw '代理端口无效，请把 CLASH_PORT 设为 1 到 65535 之间的数字。'
    }
    Write-Host "代理端口 $value ($source)"
    return [int]$value
}

try {
    $appPath = Find-App
    $port = Find-ProxyPort
    $proxy = "http://127.0.0.1:$port"
    Write-Host "应用 $appPath"

    if ($Action -eq 'Check') {
        $curl = Join-Path $env:SystemRoot 'System32\curl.exe'
        if (-not (Test-Path -LiteralPath $curl -PathType Leaf)) { throw '连接检查需要 Windows 自带的 curl.exe。' }
        $env:NO_PROXY = $null
        $result = & $curl -q --proxy $proxy --connect-timeout 4 --max-time 12 --silent --output NUL --write-out '%{http_connect}/%{http_code}' 'https://www.google.com/generate_204'
        if ($LASTEXITCODE -ne 0 -or $result -ne '200/204') {
            throw "Google HTTPS 检查失败（$result）。请检查 Clash 是否运行、端口和规则是否正确，以及节点是否可用。"
        }
        Write-Host '通过代理访问 Google 成功 (200/204)。应用登录请在启动后验证。'
        exit 0
    }

    $processName = [IO.Path]::GetFileNameWithoutExtension($appPath)
    $sessionId = [Diagnostics.Process]::GetCurrentProcess().SessionId
    if (Get-Process -Name $processName -ErrorAction SilentlyContinue | Where-Object SessionId -eq $sessionId) {
        throw '应用已经运行。请先保存工作并完全退出 Antigravity，再双击启动脚本。'
    }

    $client = New-Object Net.Sockets.TcpClient
    try {
        $pending = $client.BeginConnect('127.0.0.1', $port, $null, $null)
        if (-not $pending.AsyncWaitHandle.WaitOne(2000)) { throw 'timeout' }
        $client.EndConnect($pending)
    } catch {
        throw "无法连接 127.0.0.1:$port。请先启动 Clash 并核对 HTTP 或混合端口。"
    } finally {
        $client.Close()
    }

    $env:HTTP_PROXY = $proxy
    $env:HTTPS_PROXY = $proxy
    $env:ALL_PROXY = $proxy
    $env:NO_PROXY = 'localhost,127.0.0.1,::1'
    $arguments = @("--proxy-server=$proxy", '--proxy-bypass-list=localhost;127.0.0.1;::1;<local>')
    Start-Process -FilePath $appPath -WorkingDirectory ([IO.Path]::GetDirectoryName($appPath)) -ArgumentList $arguments -ErrorAction Stop
} catch {
    [Console]::Error.WriteLine($_.Exception.Message)
    exit 1
}
