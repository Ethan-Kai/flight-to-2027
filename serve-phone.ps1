param([int]$Port = 8788)

$root = $PSScriptRoot
$ip = Get-NetIPConfiguration |
  Where-Object {
    $_.NetAdapter.Status -eq 'Up' -and
    $_.IPv4DefaultGateway -and
    $_.IPv4Address.IPAddress -notlike '26.*'
  } |
  ForEach-Object { $_.IPv4Address.IPAddress } |
  Select-Object -First 1

if (-not $ip) {
  throw '未找到可用的局域网 IPv4 地址，请确认电脑已连接 Wi-Fi 或热点。'
}

Write-Host "电脑本机：http://localhost:$Port/"
Write-Host "手机同 Wi-Fi 打开：http://${ip}:$Port/"
Write-Host '摄像头手势需要 HTTPS，局域网 HTTP 下仅视觉、音乐、照片与控制按钮可用。'

Set-Location -LiteralPath $root
python -m http.server $Port --bind 0.0.0.0
