$ErrorActionPreference = "Stop"

function Test-Command([string]$Name) {
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

Write-Host "Configurando EditorVideos..." -ForegroundColor Cyan

if (-not (Test-Command "node")) {
    throw "Node.js 22 ou superior nao foi encontrado. Instale em https://nodejs.org/"
}

$nodeMajor = [int]((node --version).TrimStart('v').Split('.')[0])
if ($nodeMajor -lt 22) {
    throw "Node.js 22 ou superior e obrigatorio. Versao encontrada: $(node --version)"
}

if (-not (Test-Command "ffmpeg")) {
    if (-not (Test-Command "winget")) {
        throw "FFmpeg nao encontrado e o winget nao esta disponivel. Instale o FFmpeg manualmente e execute novamente."
    }

    Write-Host "Instalando FFmpeg..." -ForegroundColor Yellow
    winget install --id Gyan.FFmpeg --exact --accept-package-agreements --accept-source-agreements
    $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User")
}

$pythonCommand = Get-Command python -ErrorAction SilentlyContinue
$pythonExe = $null
$pythonOk = $false
if ($pythonCommand) {
    $pythonExe = $pythonCommand.Source
    $versionText = & $pythonExe -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')"
    $parts = $versionText.Split('.')
    $pythonOk = ([int]$parts[0] -eq 3 -and [int]$parts[1] -ge 9 -and [int]$parts[1] -le 13)
}

if (-not $pythonOk) {
    if (-not (Test-Command "winget")) {
        throw "Python 3.9 a 3.13 nao encontrado. Instale o Python 3.12 e execute novamente."
    }

    Write-Host "Instalando Python 3.12 para compatibilidade com o Whisper..." -ForegroundColor Yellow
    winget install --id Python.Python.3.12 --exact --accept-package-agreements --accept-source-agreements
    $pythonPath = Join-Path $env:LOCALAPPDATA "Programs\Python\Python312\python.exe"
    if (-not (Test-Path $pythonPath)) {
        throw "Python 3.12 foi instalado, mas nao foi localizado. Feche e abra o terminal e execute npm run setup novamente."
    }
    $pythonExe = $pythonPath
}

Write-Host "Criando ambiente Python e instalando Whisper..." -ForegroundColor Yellow
& $pythonExe -m venv .venv
& .\.venv\Scripts\python.exe -m pip install --upgrade pip
& .\.venv\Scripts\python.exe -m pip install -r requirements.txt

Write-Host "Instalando HyperFrames..." -ForegroundColor Yellow
npm install
npx hyperframes browser ensure
npx hyperframes skills update

Write-Host "Instalacao concluida." -ForegroundColor Green
Write-Host "Execute 'npm run doctor' para validar o ambiente."

