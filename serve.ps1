# Fireflies local server. Serves this folder at http://localhost:8650/ so the
# browser allows the microphone. Nothing leaves your computer except what the
# browser's own speech service sends while you use voice.
# KEEP THIS WINDOW OPEN while you use Fireflies. Closing it stops the site.
$ErrorActionPreference = 'Continue'
$root = [IO.Path]::GetFullPath($PSScriptRoot)
if (-not $root.EndsWith([IO.Path]::DirectorySeparatorChar)) { $root += [IO.Path]::DirectorySeparatorChar }
$types = @{ '.html' = 'text/html; charset=utf-8'; '.md' = 'text/plain; charset=utf-8'; '.txt' = 'text/plain; charset=utf-8'; '.js' = 'text/javascript'; '.png' = 'image/png'; '.jpg' = 'image/jpeg'; '.ico' = 'image/x-icon' }

# find a free port, starting at 8650
$l = $null; $url = $null; $lastErr = $null
foreach ($port in 8650..8660) {
  $try = New-Object Net.HttpListener
  $try.Prefixes.Add("http://localhost:$port/")
  try { $try.Start(); $l = $try; $url = "http://localhost:$port/"; break }
  catch { $lastErr = $_.Exception.Message; try { $try.Close() } catch {} }
}
if (-not $l) {
  Write-Host ""
  Write-Host "Fireflies could not start a local server." -ForegroundColor Red
  Write-Host "Reason: $lastErr"
  Write-Host "You can still open index.html directly; typing works, the mic may be blocked."
  Read-Host "Press Enter to close"
  exit 1
}

Write-Host ""
Write-Host "  Fireflies is running at $url" -ForegroundColor Yellow
Write-Host "  Keep this window open. Close it when you're done."
Write-Host ""

$browser = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe", "$env:LocalAppData\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
try { if ($browser) { Start-Process $browser $url } else { Start-Process $url } } catch { Write-Host "Open $url in Chrome or Edge." }

while ($l.IsListening) {
  $c = $null
  try { $c = $l.GetContext() } catch { break }
  # one bad request (a reload that cancels a download, etc.) must never kill the server
  try {
    $p = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath.TrimStart('/'))
    if (-not $p) { $p = 'index.html' }
    $f = [IO.Path]::GetFullPath((Join-Path $root $p))
    $c.Response.Headers.Add('Cache-Control', 'no-store')
    if ($f.StartsWith($root) -and (Test-Path -LiteralPath $f -PathType Leaf)) {
      $b = [IO.File]::ReadAllBytes($f)
      $t = $types[[IO.Path]::GetExtension($f).ToLower()]; if ($t) { $c.Response.ContentType = $t }
      $c.Response.ContentLength64 = $b.Length
      $c.Response.OutputStream.Write($b, 0, $b.Length)
    } else { $c.Response.StatusCode = 404 }
  } catch {
    # the browser hung up early; ignore it
  } finally {
    try { $c.Response.Close() } catch {}
  }
}
