$ErrorActionPreference = "Stop"
Set-Location -LiteralPath (Split-Path -Parent $PSScriptRoot)

docker compose down
if ($LASTEXITCODE -ne 0) {
    throw "Gophish 컨테이너를 종료하지 못했습니다."
}

