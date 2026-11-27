param(
    [string]$DataVF = 'D:\K5-L23-DAY13-NgoThiMinhQuang-2A202603146-PointCloud-Cuboid-Lab\data\Data-VF\Data-VF',
    [string]$CvatHost = 'http://localhost:8080',
    [string]$CvatUser = 'Ngngothiminhquang'
)

$ErrorActionPreference = 'Stop'
$env:PYTHONUTF8 = '1'
$repoRoot = Split-Path -Parent $PSScriptRoot
$pythonExe = Join-Path $repoRoot '.venv\Scripts\python.exe'
if (-not (Test-Path -LiteralPath $pythonExe)) {
    throw 'Khong tim thay .venv\Scripts\python.exe. Xem HUONG_DAN_146.md.'
}
Push-Location $repoRoot
try {
    if (-not (Test-Path -LiteralPath 'd14_146/pred_A.json')) {
        throw 'Chua co d14_146/pred_A.json.'
    }
    Write-Host 'Tao task D14-146-A. Nhap mat khau CVAT khi duoc hoi (ky tu khong hien tren man hinh).'
    & $pythonExe scripts/vf_cvat.py prelabel --student '146' --task A --data $DataVF --boxes d14_146/pred_A.json --host $CvatHost --user $CvatUser
    if ($LASTEXITCODE -ne 0) {
        throw 'Chua tao task thanh cong. Giu nguyen pred_A.json va gui lai thong bao loi (khong gui mat khau).'
    }
    Write-Host 'Mo D14-146-A tren CVAT, sua du 3 frame bang Shape roi Save. Xem HUONG_DAN_146.md muc 4.'
}
finally {
    Pop-Location
}
