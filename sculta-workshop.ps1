# ============================================================
#  Sculta 3D 建模工作台
#  由 Trae 配置生成 | 双击桌面快捷方式即可进入
# ============================================================

$ErrorActionPreference = 'Stop'
$nodeBin = Join-Path $env:LOCALAPPDATA 'node-v26.15.0-win-x64'
$env:PATH = "$nodeBin;$env:PATH"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root
$scriptsDir = Join-Path $root 'scripts'
$modelsDir  = Join-Path $root 'models'
New-Item -ItemType Directory -Force -Path $scriptsDir, $modelsDir | Out-Null

$template = @'
# ===== Sculta-Pipe 建模脚本 =====
# 用法: 对象名 = 图元 | 操作 | 操作...
# 例子: 盒子开孔、倒角、镜像等, 最后一行是要导出的对象
# 语法速查: 菜单选 [3] 查看语言手册

# 示例: 四孔法兰盘 (可直接修改)
flange = box(4, 2, 0.4)
  | cut(cyl(0.5, 1))
  | cut(cyl(0.25, 1), at=[(-1.4,-0.5,0), (-1.4,0.5,0), (1.4,-0.5,0), (1.4,0.5,0)])
flange
'@

function Show-Banner {
    Clear-Host
    Write-Host ''
    Write-Host '  ============================================' -ForegroundColor Cyan
    Write-Host '     Sculta 3D 建模工作台  v0.4.7' -ForegroundColor Cyan
    Write-Host '     纯 Rust 3D 建模引擎 | AI Agent 友好' -ForegroundColor Gray
    Write-Host '  ============================================' -ForegroundColor Cyan
    Write-Host ''
}

function Invoke-NewModel {
    $name = Read-Host '模型名称 (英文/数字, 如 phone-stand)'
    if ([string]::IsNullOrWhiteSpace($name)) { Write-Host '  已取消'; return }
    $name = ($name -replace '[^\w-]', '')
    if (-not $name) { Write-Host '  名称无效'; return }

    $pipe = Join-Path $scriptsDir "$name.pipe"
    if (-not (Test-Path $pipe)) { $template | Set-Content -Path $pipe -Encoding UTF8 }
    Write-Host ''
    Write-Host "  正在打开编辑器: $pipe" -ForegroundColor Yellow
    Write-Host '  修改脚本 -> 保存 -> 关闭记事本, 即开始建模...' -ForegroundColor Yellow
    Start-Process notepad $pipe -Wait

    $glb = Join-Path $modelsDir "$name.glb"
    $png = Join-Path $modelsDir "$name.png"
    $svg = Join-Path $modelsDir "$name.svg"
    Write-Host ''
    Write-Host '  正在建模...' -ForegroundColor Yellow
    Get-Content $pipe -Raw | & sculta eval --strict --out $glb --render $png --draw $svg
    if ($LASTEXITCODE -eq 0 -and (Test-Path $png)) {
        Write-Host ''
        Write-Host "  [OK] 模型已生成 -> models\$name.glb / .png / .svg" -ForegroundColor Green
        Start-Process $png
    } else {
        Write-Host ''
        Write-Host '  [失败] 请检查脚本语法后重试 (选择本模型名可再次编辑)' -ForegroundColor Red
    }
}

function Open-ModelsFolder {
    Start-Process explorer.exe $modelsDir
}

function Open-SpitDemo {
    $demo = Join-Path $modelsDir 'dafengjiang-spit-3D.html'
    if (Test-Path $demo) {
        Write-Host '  正在浏览器打开: 大风江沙嘴 3D 互动演示...' -ForegroundColor Yellow
        Start-Process $demo
    } else {
        Write-Host '  未找到演示文件 models\dafengjiang-spit-3D.html' -ForegroundColor Red
    }
}

function Show-Spec {
    & sculta spec
}

function Invoke-Sync {
    if (-not (Test-Path (Join-Path $root '.git'))) {
        Write-Host '  尚未关联 GitHub 仓库, 请先在 Trae 中完成仓库配置' -ForegroundColor Yellow
        return
    }
    try {
        Set-Location $root
        & git add -A
        $status = & git status --porcelain
        if (-not $status) { Write-Host '  没有新的改动需要同步'; return }
        & git commit -m "update models $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
        & git push
        Write-Host '  [OK] 已同步到 GitHub' -ForegroundColor Green
    } catch {
        Write-Host "  同步失败: $_" -ForegroundColor Red
    }
}

while ($true) {
    Show-Banner
    Write-Host '  [1] 新建 / 编辑模型   (生成 GLB + 渲染图 + 图纸)'
    Write-Host '  [2] 打开模型文件夹'
    Write-Host '  [3] 查看语言手册'
    Write-Host '  [4] 演示: 大风江沙嘴 3D 互动 (第19题)'
    Write-Host '  [5] 同步到 GitHub'
    Write-Host '  [0] 退出'
    Write-Host ''
    $choice = Read-Host '请选择'
    switch ($choice) {
        '1' { Invoke-NewModel }
        '2' { Open-ModelsFolder }
        '3' { Show-Spec }
        '4' { Open-SpitDemo }
        '5' { Invoke-Sync }
        '0' { exit }
    }
    if ($choice -ne '0') {
        Write-Host ''
        Read-Host '按回车返回菜单'
    }
}
