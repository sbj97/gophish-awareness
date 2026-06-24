$ErrorActionPreference = "Stop"
Set-Location -LiteralPath (Split-Path -Parent $PSScriptRoot)

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "Docker Desktop이 설치되어 있지 않거나 PATH에서 찾을 수 없습니다."
    Write-Host "Docker 설치 후 다시 실행하세요: https://www.docker.com/products/docker-desktop/"
    exit 1
}

docker compose up -d
if ($LASTEXITCODE -ne 0) {
    throw "Gophish 컨테이너를 시작하지 못했습니다."
}

Write-Host ""
Write-Host "Gophish 관리자 화면: http://localhost:3333"
Write-Host "교육용 랜딩 서버: http://localhost:8282"
Write-Host "초기 관리자 비밀번호 확인: docker logs gophish-awareness"

