# PowerShell Static File Web Server for 3D Car Game
# Bypasses CORS and serves files locally without Node.js or Python.

$port = 3000
$started = $false
$listener = New-Object System.Net.HttpListener

# Automatically search for a free port in range [3000, 3100] to resolve conflicts
while (-not $started -and $port -lt 3100) {
    try {
        $listener.Prefixes.Clear()
        $listener.Prefixes.Add("http://localhost:$port/")
        $listener.Start()
        $started = $true
    } catch {
        $port++
    }
}

if (-not $started) {
    Write-Error "Could not find a free port between 3000 and 3100 to start the web server!"
    pause
    Exit
}

Write-Host "==================================================" -ForegroundColor Green
Write-Host "  PowerShell Web Server started successfully!" -ForegroundColor Green
Write-Host "  Serving assets from: $PSScriptRoot"
Write-Host "  URL: http://localhost:$port" -ForegroundColor Cyan
Write-Host "  [Keep this window open while playing the game]" -ForegroundColor Yellow
Write-Host "=================================================="

# Auto-open default browser directly to the active port
try {
    Start-Process "http://localhost:$port"
} catch {
    Write-Host "Could not automatically open browser. Please manually navigate to http://localhost:$port" -ForegroundColor Red
}

$mimeTypes = @{
    ".html" = "text/html"
    ".css"  = "text/css"
    ".js"   = "text/javascript"
    ".json" = "application/json"
    ".png"  = "image/png"
    ".jpg"  = "image/jpeg"
    ".jpeg" = "image/jpeg"
    ".svg"  = "image/svg+xml"
    ".glb"  = "model/gltf-binary"
    ".gltf" = "model/gltf+json"
}

while ($listener.IsListening) {
    try {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        # Add CORS Headers
        $response.Headers.Add("Access-Control-Allow-Origin", "*")
        $response.Headers.Add("Access-Control-Allow-Methods", "GET, OPTIONS")
        $response.Headers.Add("Access-Control-Allow-Headers", "Content-Type")

        if ($request.HttpMethod -eq "OPTIONS") {
            $response.StatusCode = 200
            $response.Close()
            continue
        }

        # Resolve path using [System.Uri] which is always loaded by default on modern Windows PowerShell
        $urlPath = [System.Uri]::UnescapeDataString($request.Url.LocalPath)
        if ($urlPath -eq "/") { $urlPath = "/index.html" }
        
        $cleanedPath = $urlPath.TrimStart('/')
        $filePath = Join-Path $PSScriptRoot $cleanedPath

        if (Test-Path $filePath -PathType Leaf) {
            $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
            $contentType = $mimeTypes[$ext]
            if ($null -eq $contentType) {
                $contentType = "application/octet-stream"
            }
            
            $response.ContentType = $contentType
            $response.StatusCode = 200

            # Stream the file to prevent memory spikes for large models (racetrack.glb ~77MB)
            $fileStream = [System.IO.File]::OpenRead($filePath)
            $response.ContentLength64 = $fileStream.Length
            
            try {
                $fileStream.CopyTo($response.OutputStream)
            } finally {
                $fileStream.Close()
            }
        } else {
            $response.StatusCode = 404
            $response.ContentType = "text/plain"
            $errorBytes = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found")
            $response.OutputStream.Write($errorBytes, 0, $errorBytes.Length)
        }
    } catch {
        Write-Host "Error handling request: $_" -ForegroundColor Red
    } finally {
        if ($null -ne $response) {
            try { $response.Close() } catch {}
        }
    }
}
