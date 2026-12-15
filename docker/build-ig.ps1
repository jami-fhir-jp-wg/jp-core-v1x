# Build the IG in a Docker container.
# Runs the same steps as `docker compose up --build` (entrypoint.sh), removes the container
# afterwards and shows the elapsed time.
$ErrorActionPreference = "Stop"

$timer = [System.Diagnostics.Stopwatch]::StartNew()

Push-Location $PSScriptRoot
try {
    New-Item -ItemType Directory -Force (Join-Path $PSScriptRoot "..\output") | Out-Null

    Write-Host "=== Docker build ==="
    docker compose build ig_compiler
    if ($LASTEXITCODE -ne 0) {
        throw "Docker build failed (exit code: $LASTEXITCODE)"
    }

    Write-Host "=== Docker run ==="
    docker compose run --rm ig_compiler
    if ($LASTEXITCODE -ne 0) {
        throw "IG Publisher build failed (exit code: $LASTEXITCODE)"
    }

    Write-Host "=== IG Publisher build completed ==="
}
finally {
    Pop-Location
    $timer.Stop()
    Write-Host ""
    Write-Host "=================================="
    Write-Host ("Total elapsed time: {0:hh\:mm\:ss\.fff}" -f $timer.Elapsed)
    Write-Host "=================================="
}
