# ============================================
# Flight Booking Website - Auto Start Script
# ============================================
# Script tu dong chay toan bo du an
# ============================================

# Set encoding to UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Flight Booking Website - Auto Starter" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# ============================================
# BUOC 0: CLEANUP - Kill tat ca Node.js processes
# ============================================
Write-Host "[INFO] Dang kiem tra va dong cac processes cu..." -ForegroundColor Blue

$nodeProcesses = Get-Process -Name "node" -ErrorAction SilentlyContinue
if ($nodeProcesses) {
    Write-Host "[WARNING] Tim thay $($nodeProcesses.Count) Node.js process(es) dang chay" -ForegroundColor Yellow
    Write-Host "[INFO] Dang dong tat ca Node.js processes..." -ForegroundColor Blue
    
    try {
        Stop-Process -Name "node" -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
        Write-Host "[OK] Da dong tat ca Node.js processes" -ForegroundColor Green
    } catch {
        Write-Host "[WARNING] Khong the dong mot so processes, tiep tuc..." -ForegroundColor Yellow
    }
} else {
    Write-Host "[OK] Khong co Node.js process nao dang chay" -ForegroundColor Green
}

Write-Host ""

# Lay duong dan thu muc hien tai
$ROOT_DIR = $PSScriptRoot
$BACKEND_DIR = Join-Path $ROOT_DIR "flight_booking_be"
$FRONTEND_DIR = Join-Path $ROOT_DIR "flight_booking_fe"
$ADMIN_DIR = Join-Path $ROOT_DIR "flight_booking_admin_fe"

# Kiem tra Node.js
Write-Host "[INFO] Dang kiem tra Node.js..." -ForegroundColor Blue
try {
    $nodeVersion = node --version
    Write-Host "[OK] Node.js da duoc cai dat: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Node.js chua duoc cai dat!" -ForegroundColor Red
    Write-Host "[WARNING] Vui long cai dat Node.js tu: https://nodejs.org/" -ForegroundColor Yellow
    pause
    exit 1
}

# Kiem tra npm
Write-Host "[INFO] Dang kiem tra npm..." -ForegroundColor Blue
try {
    $npmVersion = npm --version
    Write-Host "[OK] npm da duoc cai dat: v$npmVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] npm chua duoc cai dat!" -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Buoc 1: Kiem tra Dependencies" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Ham kiem tra va cai dat dependencies
function Install-Dependencies {
    param($Directory, $Name)
    
    Write-Host "[INFO] Dang kiem tra $Name..." -ForegroundColor Blue
    
    if (-not (Test-Path $Directory)) {
        Write-Host "[ERROR] Khong tim thay thu muc: $Directory" -ForegroundColor Red
        return $false
    }
    
    Push-Location $Directory
    
    if (-not (Test-Path "node_modules")) {
        Write-Host "[WARNING] Chua cai dat dependencies cho $Name" -ForegroundColor Yellow
        Write-Host "[INFO] Dang cai dat dependencies cho $Name... (co the mat vai phut)" -ForegroundColor Blue
        npm install
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK] Da cai dat dependencies cho $Name" -ForegroundColor Green
        } else {
            Write-Host "[ERROR] Loi khi cai dat dependencies cho $Name" -ForegroundColor Red
            Pop-Location
            return $false
        }
    } else {
        Write-Host "[OK] $Name da co dependencies" -ForegroundColor Green
    }
    
    Pop-Location
    return $true
}

# Cai dat dependencies cho tung phan
$backendReady = Install-Dependencies $BACKEND_DIR "Backend"
$frontendReady = Install-Dependencies $FRONTEND_DIR "Frontend User"
$adminReady = Install-Dependencies $ADMIN_DIR "Admin Dashboard"

if (-not ($backendReady -and $frontendReady -and $adminReady)) {
    Write-Host "[ERROR] Co loi xay ra khi cai dat dependencies!" -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Buoc 2: Khoi dong cac Services" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Kiem tra file .env cho backend
Push-Location $BACKEND_DIR
if (-not (Test-Path ".env")) {
    Write-Host "[WARNING] Khong tim thay file .env trong Backend!" -ForegroundColor Yellow
    Write-Host "[INFO] File .env da ton tai, bo qua buoc tao moi" -ForegroundColor Blue
} else {
    Write-Host "[OK] File .env da ton tai" -ForegroundColor Green
}
Pop-Location

Write-Host ""
Write-Host "[INFO] Dang khoi dong Backend..." -ForegroundColor Blue
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$BACKEND_DIR'; Write-Host 'Backend Server Starting...' -ForegroundColor Green; npm run dev"

Write-Host "[OK] Backend dang khoi dong tai: http://localhost:3000" -ForegroundColor Green
Start-Sleep -Seconds 3

Write-Host "[INFO] Dang khoi dong Frontend User..." -ForegroundColor Blue
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$FRONTEND_DIR'; Write-Host 'Frontend User Starting...' -ForegroundColor Green; npm start"

Write-Host "[OK] Frontend User dang khoi dong tai: http://localhost:4200" -ForegroundColor Green
Start-Sleep -Seconds 3

Write-Host "[INFO] Dang khoi dong Admin Dashboard..." -ForegroundColor Blue
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$ADMIN_DIR'; Write-Host 'Admin Dashboard Starting...' -ForegroundColor Green; npm start"

Write-Host "[OK] Admin Dashboard dang khoi dong tai: http://localhost:4201" -ForegroundColor Green

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Dang cho cac services khoi dong..." -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[INFO] Vui long doi khoang 30-60 giay de cac services khoi dong hoan tat..." -ForegroundColor Blue

# Doi 15 giay
for ($i = 15; $i -gt 0; $i--) {
    Write-Host "Dang doi... $i giay" -NoNewline -ForegroundColor Yellow
    Start-Sleep -Seconds 1
    Write-Host "`r" -NoNewline
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  TAT CA SERVICES DA DUOC KHOI DONG!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""

Write-Host "Cac URL de truy cap:" -ForegroundColor Cyan
Write-Host ""
Write-Host "   Backend API:       http://localhost:3000" -ForegroundColor Yellow
Write-Host "   API Documentation: http://localhost:3000/api-docs" -ForegroundColor Yellow
Write-Host "   Frontend User:     http://localhost:4200" -ForegroundColor Yellow
Write-Host "   Admin Dashboard:   http://localhost:4201" -ForegroundColor Yellow
Write-Host ""

Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Hoi nguoi dung co muon mo browser khong
$openBrowser = Read-Host "Ban co muon mo browser tu dong? (Y/N)"

if ($openBrowser -eq "Y" -or $openBrowser -eq "y") {
    Write-Host "[INFO] Dang mo browser..." -ForegroundColor Blue
    Start-Process "http://localhost:4200"
    Start-Sleep -Seconds 2
    Start-Process "http://localhost:4201"
    Write-Host "[OK] Da mo browser!" -ForegroundColor Green
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  CHUC BAN CODE VUI VE!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""

Write-Host "[WARNING] Luu y: De dung tat ca services, dong cac cua so PowerShell da mo." -ForegroundColor Yellow
Write-Host "[INFO] Nhan Enter de dong cua so nay..." -ForegroundColor Blue
Read-Host
