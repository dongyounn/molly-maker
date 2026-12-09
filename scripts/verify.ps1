# 만든 제품을 Edge/Chrome(화면 없이)으로 열어 자동 점검한다. 사용: scripts\verify.ps1 output\<이름>
# PowerShell 5.1 이상. 하는 일: 인터넷 호출 검사, index.html#test 결과(TEST PASS), 휴대폰·컴퓨터 폭 캡처.
param([Parameter(Mandatory=$true)][string]$Dir)
$ErrorActionPreference = 'Stop'
$NativeErr = 'SilentlyContinue'  # Edge/Chrome 이 stderr 로 로그를 찍어도 중단되지 않게(PowerShell 5.1 은 Stop 이면 오류로 멈춘다)
$f = Join-Path (Resolve-Path $Dir) 'index.html'
if (-not (Test-Path $f)) { Write-Output "FAIL: $f 이 없어요"; exit 2 }
$fail = 0
$html = [System.IO.File]::ReadAllText($f, [System.Text.Encoding]::UTF8)
if ($html -match '(?i)<(script|img|link|iframe|source|video|audio|embed)[^>]*(src|href)="https?://|url\(["'']?https?://|fetch\(["'']https?://|XMLHttpRequest|@import +url\(https?') { Write-Output "FAIL: 인터넷에서 불러오는 코드가 있어요(오프라인으로 열려야 해요)"; $fail = 1 } else { Write-Output "PASS: 인터넷 호출 없음" }
$cands = @("$env:ProgramFiles (x86)\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe")
$b = $cands | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $b) { Write-Output "SKIP: Edge/Chrome 을 못 찾아 자동 점검을 못 했어요. 파일을 직접 열어 확인해 주세요."; exit 3 }
$url = ([System.Uri]$f).AbsoluteUri
$ErrorActionPreference = $NativeErr
$dom = & $b --headless=new --disable-gpu --virtual-time-budget=10000 --dump-dom "$url#test" 2>$null | Out-String
$m = [regex]::Match($dom, '<title>([^<]*)')
$t = if ($m.Success) { $m.Groups[1].Value } else { '' }
if ($t -like 'TEST PASS*') { Write-Output "PASS: 자동 점검 통과 ($t)" } else { Write-Output ("FAIL: 자동 점검 결과 → " + $(if ($t) { $t } else { '제목 없음(자동 점검이 안 들어 있어요)' })); $fail = 1 }
$dir = Split-Path $f
& $b --headless=new --disable-gpu --hide-scrollbars --window-size=420,860 --screenshot="$dir\screenshot-phone.png" $url 2>$null | Out-Null
& $b --headless=new --disable-gpu --hide-scrollbars --window-size=1100,800 --screenshot="$dir\screenshot-desktop.png" $url 2>$null | Out-Null
$ErrorActionPreference = 'Stop'
if (Test-Path "$dir\screenshot-phone.png") { Write-Output "캡처: $dir\screenshot-phone.png" }
if ($fail -eq 0) { Write-Output "결과: PASS" } else { Write-Output "결과: FAIL" }
exit $fail
