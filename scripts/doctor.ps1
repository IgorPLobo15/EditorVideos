$ErrorActionPreference = "Continue"
$failed = $false

function Check([string]$Name, [string]$Executable, [string[]]$Arguments) {
    try {
        if (-not (Get-Command $Executable -ErrorAction SilentlyContinue)) {
            throw "$Executable nao encontrado"
        }

        $output = @(& $Executable @Arguments 2>&1)
        $exitCode = $LASTEXITCODE
        $result = $output | Select-Object -First 1
        if ($exitCode -ne 0) { throw ($output -join [Environment]::NewLine) }
        Write-Host "[OK] $Name - $result" -ForegroundColor Green
    } catch {
        $script:failed = $true
        Write-Host "[ERRO] $Name - $($_.Exception.Message)" -ForegroundColor Red
    }
}

Check "Node.js" "node" @("--version")
Check "FFmpeg" "ffmpeg" @("-version")
Check "Python do projeto" ".\.venv\Scripts\python.exe" @("--version")
Check "Whisper" ".\.venv\Scripts\python.exe" @("-c", "import faster_whisper; print('faster-whisper carregado')")
Check "HyperFrames" "npx" @("hyperframes", "--version")

if ($failed) {
    Write-Host "Ambiente incompleto. Execute npm run setup." -ForegroundColor Yellow
    exit 1
}

npx hyperframes doctor

