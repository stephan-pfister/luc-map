Set-Location $PSScriptRoot
Start-Process "http://localhost:8080/map.html"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:8080/")
$listener.Start()
Write-Host "Server running on http://localhost:8080"
while ($true) {
    $ctx = $listener.GetContext()
    $localPath = $ctx.Request.Url.LocalPath.TrimStart("/")
    if ($localPath -eq "") { $localPath = "map.html" }
    $file = Join-Path $PWD $localPath
    if (Test-Path $file) {
        $bytes = [System.IO.File]::ReadAllBytes($file)
        $ctx.Response.ContentLength64 = $bytes.Length
        $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    }
    else {
        $ctx.Response.StatusCode = 404
    }
    $ctx.Response.Close()
}
