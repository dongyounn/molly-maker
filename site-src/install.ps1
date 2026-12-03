# 몰리 메이커 설치·실행(Windows). 사이트에서 복사한 명령이 이 파일을 받아 실행한다.
# 하는 일: ~\molly-work\molly-maker 폴더에 키트를 받아 풀고, 명세서를 저장하고, Claude Code(없으면 Codex)를 열어 명세서를 넘긴다.
# 환경변수: MOLLY_BASE, MOLLY_SPEC(base64), MOLLY_TOOL, MOLLY_DIR, MOLLY_NO_LAUNCH=1
$ErrorActionPreference = 'Stop'
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$base = $env:MOLLY_BASE; $spec = $env:MOLLY_SPEC
if (-not $base) { Write-Output "사이트 주소(MOLLY_BASE)가 없어요. 사이트에서 복사한 명령을 그대로 붙여넣어 주세요."; exit 1 }
$root = if ($env:MOLLY_DIR) { $env:MOLLY_DIR } else { Join-Path $HOME 'molly-work' }
$dest = Join-Path $root 'molly-maker'
Write-Output "몰리 메이커를 준비할게요."
New-Item -ItemType Directory -Force -Path $dest | Out-Null
$tmp = Join-Path $env:TEMP ("molly-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
try {
  Write-Output "① 키트를 받는 중... ($base/kit.zip)"
  Invoke-WebRequest "$base/kit.zip" -UseBasicParsing -OutFile (Join-Path $tmp 'kit.zip')
  Expand-Archive -Path (Join-Path $tmp 'kit.zip') -DestinationPath $dest -Force
  Write-Output "   -> $dest (만든 제품은 output 폴더에 남아 있어요)"
  New-Item -ItemType Directory -Force -Path (Join-Path $dest 'specs'), (Join-Path $dest 'output') | Out-Null
  $f = $null
  if ($spec) {
    $f = Join-Path $dest ("specs\spec-" + (Get-Date -Format 'yyyyMMdd-HHmmss') + ".md")
    [System.IO.File]::WriteAllText($f, $Utf8.GetString([Convert]::FromBase64String($spec)), $Utf8)
    Write-Output "② 명세서를 저장했어요: $f"
    Write-Output ""; Write-Output "── 명세서 미리보기: 이 글이 그대로 AI에게 전달돼요 ──"
    Get-Content $f -Encoding UTF8 | Select-Object -First 30
    Write-Output "──────────────────────────────────────────────"
    Write-Output "AI는 이 폴더($dest)에서 파일을 만들고 명령을 실행할 수 있어요. 내가 쓴 글이 아니라면 n 을 입력하세요."
    # 사람이 있는 창이면 반드시 확인한다(환경변수로 건너뛸 수 없다). 입력이 막힌 자동 실행이면 미리보기만 보여 준다.
    if ([Environment]::UserInteractive -and -not [Console]::IsInputRedirected) {
      $ans = Read-Host "이 내용으로 시작할까요? [Enter=예 / n=아니오]"
      if ($ans -match '^(n|N|아니오|아니요)$') { Write-Output "취소했어요. 키트는 $dest 에 준비돼 있어요."; exit 0 }
    }
  } else { Write-Output "② 명세서가 없어서 키트만 준비했어요." }
} finally { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue }
$tool = $env:MOLLY_TOOL
if (-not $tool) { if (Get-Command claude -ErrorAction SilentlyContinue) { $tool = 'claude' } elseif (Get-Command codex -ErrorAction SilentlyContinue) { $tool = 'codex' } }
if (-not $tool) {
  Write-Output ""; Write-Output "Claude Code 도 Codex 도 아직 없어요. 먼저 Claude Code 를 설치하고 로그인해 주세요:"
  Write-Output "   irm https://claude.ai/install.ps1 | iex"; Write-Output "   (설치 후 PowerShell 을 닫고 다시 열어 claude 를 한 번 실행해 로그인)"
  Write-Output "그다음 아래를 실행하면 이어서 만들어져요:"; Write-Output "   cd `"$dest`""; if ($f) { Write-Output "   claude (Get-Content -Raw -Encoding UTF8 `"$f`")" }
  exit 0
}
if ($env:MOLLY_NO_LAUNCH -eq '1') { Write-Output "(실행은 건너뜀: MOLLY_NO_LAUNCH=1)"; exit 0 }
Write-Output "③ $tool 을 열어요. 폴더를 믿을지 물으면 '예'를 고르세요."
Set-Location $dest
if ($f) { & $tool ([System.IO.File]::ReadAllText($f, $Utf8)) } else { & $tool }
