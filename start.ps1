$ErrorActionPreference = 'Stop'
$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 0)
$listener.Start()
$port = ([System.Net.IPEndPoint]$listener.LocalEndpoint).Port
$listener.Stop()
$url = "http://127.0.0.1:$port/"
Write-Host "GitHub Easy Start is running at $url"
Write-Host 'Keep this window open. Press Ctrl+C to stop the local server.'
Start-Process $url
$python = Get-Command py.exe -ErrorAction SilentlyContinue
if ($python) { & $python.Source -3 -m http.server $port --bind 127.0.0.1 --directory $PSScriptRoot }
else { & python -m http.server $port --bind 127.0.0.1 --directory $PSScriptRoot }
