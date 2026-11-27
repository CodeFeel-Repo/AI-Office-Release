# CodeFeel AI Office · Release

JavaFX로 만든 Windows x64용 AI 계정 연결·사용량 관리 앱의 배포 저장소입니다.

[최신 Release](https://github.com/CodeFeel-Repo/AI-Office-Release/releases/latest) · [v1.0.1 ZIP 다운로드](https://github.com/CodeFeel-Repo/AI-Office-Release/releases/download/v1.0.1/AI-Office-Release-1.0.1-windows-x64.zip) · [소스 프로젝트](https://github.com/CodeFeel-Repo/AI-Office)

## 주요 기능

- ChatGPT 계정으로 공식 Codex CLI 연결
- Google 계정으로 공용 Antigravity CLI의 Gemini 연결
- 앱 시작 시 저장된 인증 확인과 사용량 자동 조회
- 사용량 가로 막대, 연결 해제·새로고침 아이콘
- 어두운 테마, 창 크기에 맞춘 카드 배치, 시작 로딩 창

현재 Home은 계정 연결과 사용량 확인 화면입니다. 메시지 입력·대화 기능은 제공하지 않습니다.

## 실행 환경

| 항목 | 요구 사항 |
| --- | --- |
| 운영체제 | Windows x64 |
| Java | Java 17 이상(x64), `javaw.exe` 사용 가능 |
| ChatGPT 연결 | 공식 Codex CLI 별도 설치 및 해당 계정 인증 |
| Gemini 연결 | 공용 Antigravity CLI(`agy.exe`) 별도 설치 및 Google 계정 인증 |
| 네트워크 | 계정 인증·사용량 조회 시 인터넷 연결 |

JavaFX와 Gson은 배포본의 `lib`에 포함되어 있습니다. Java·Codex CLI·Antigravity CLI 실행 파일은 동봉하지 않습니다.

- [Codex CLI 공식 안내](https://developers.openai.com/codex/cli/)
- [Antigravity CLI 공식 설치 안내](https://antigravity.google/docs/getting-started#download-and-install)

Antigravity CLI의 Windows 기본 설치 위치는 `%LOCALAPPDATA%\agy\bin`입니다. 설치 방법은 위 공식 안내에서 확인하세요.

## 다운로드 및 실행

1. [Releases](https://github.com/CodeFeel-Repo/AI-Office-Release/releases)에서 `AI-Office-Release-1.0.1-windows-x64.zip`을 다운로드합니다.
2. ZIP 전체를 압축 해제합니다. JAR와 `lib` 폴더를 함께 유지하세요.
3. `AI-Office_Release` 폴더 안의 `CodeFeel AI Office.lnk`를 실행합니다.
4. 추가 인증이 필요하면 브라우저에서 로그인을 완료합니다.

**동봉된 바로가기는 제작 PC의 `C:\02.Java\AI-Office_Release`와 Java 설치 경로를 기준으로 만들어졌습니다.** 다른 PC·다른 위치에 압축 해제했다면 아래 방법으로 바로가기를 갱신하세요. 바로가기는 `javaw.exe`를 직접 실행하며 배치파일·PowerShell을 거쳐 앱을 시작하지 않습니다.

### 다른 PC 또는 다른 폴더에서 바로가기 만들기

먼저 Java 17 이상(x64)을 설치하고 `javaw.exe`를 PATH에서 찾을 수 있도록 설정합니다. 압축 해제한 `AI-Office_Release` 폴더에서 PowerShell을 열고 다음 명령을 실행하세요. 같은 이름의 기존 바로가기는 현재 PC의 경로에 맞게 갱신됩니다.

```powershell
$root = (Get-Location).Path
$javaw = (Get-Command javaw.exe -CommandType Application -ErrorAction Stop).Source
$appJar = Join-Path $root 'CodeFeel-AI-Office.jar'
$javafx = Join-Path $root 'lib\javafx'
$gson = @(Get-ChildItem -LiteralPath (Join-Path $root 'lib') -Filter 'gson-*.jar' -File)
if (-not (Test-Path -LiteralPath $appJar) -or $gson.Count -ne 1) {
    throw 'ZIP 전체를 압축 해제한 배포 폴더에서 실행하세요.'
}
$cache = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'CodeFeel\javafx-cache'
New-Item -ItemType Directory -Path $cache -Force | Out-Null
$shell = New-Object -ComObject WScript.Shell
$link = $shell.CreateShortcut((Join-Path $root 'CodeFeel AI Office.lnk'))
$link.TargetPath = $javaw
$link.Arguments = '"-Djavafx.cachedir=' + $cache + '" "-Dcodefeel.projectDir=' + $root + '" --module-path "' + $javafx + '" --add-modules javafx.controls -cp "' + $appJar + ';' + $gson[0].FullName + '" com.codefeel.CodeFeelApp'
$link.WorkingDirectory = $root
$link.IconLocation = $javaw + ',0'
$link.Description = 'CodeFeel AI Office - launch without a console window'
$link.WindowStyle = 1
$link.Save()
```

이후 생성된 바로가기를 더블클릭하면 됩니다. 배포 폴더를 옮기거나 Java 설치 경로가 바뀌면 다시 갱신하세요.

## 공용 CLI 연결

### ChatGPT · Codex

앱은 `CODEFEEL_CODEX_PATH`로 지정한 실행 파일, PATH와 기본 npm 설치 위치, 사용자 홈의 `.local\bin`에서 Codex CLI를 찾습니다. API 키 입력 대신 공식 CLI의 ChatGPT 계정 인증을 사용합니다.

앱 전용 인증 프로필은 `%LOCALAPPDATA%\CodeFeel\codex`에 저장됩니다. ChatGPT 카드의 연결 해제는 이 앱 전용 프로필의 계정 인증도 해제합니다.

### Gemini · Antigravity

다음 순서로 공용 `agy.exe`를 찾습니다.

1. `CODEFEEL_ANTIGRAVITY_PATH`로 지정한 실행 파일
2. `%LOCALAPPDATA%\agy\bin\agy.exe`
3. PATH
4. 사용자 홈의 `.local\bin\agy.exe`

Gemini 로그인과 사용량 조회는 같은 탐색 로직을 사용합니다. 프로젝트·배포 폴더의 `tools/antigravity/agy.exe`는 자동 선택하지 않습니다. Gemini 카드의 연결 해제는 이 앱의 연결만 종료하며 공식 Antigravity의 공유 계정 인증은 유지합니다.

CLI를 찾지 못하면 각 계정 카드에 오류와 설치·경로 안내를 표시합니다. 앱이 CLI를 자동 설치하지는 않습니다. 설치·환경 변수 변경 후 앱을 다시 실행하세요. 이미 열려 있던 터미널은 종료하고 다시 여세요.

## 배포 파일 구성

v1.0.1 배포 ZIP에는 아래 **6개 파일**이 들어 있습니다.

```text
AI-Office_Release/
├── CodeFeel AI Office.lnk
├── CodeFeel-AI-Office.jar
└── lib/
    ├── gson-2.11.0.jar
    └── javafx/
        ├── javafx-base-17.0.17-win.jar
        ├── javafx-controls-17.0.17-win.jar
        └── javafx-graphics-17.0.17-win.jar
```

README는 GitHub 저장소 안내용으로 추가한 문서입니다. 기존 배포 ZIP에는 추가하지 않았으며, 앱 실행에 필요한 파일은 위 6개 구성으로 유지합니다.

## 사용량과 문제 해결

- 막대와 백분율은 **한도 대비 사용한 비율**입니다. 잔여량을 의미하지 않습니다.
- 사용량을 받지 못하면 `조회 불가`와 안내를 표시합니다. 이를 사용량 0%로 취급하지 않습니다.
- 회전 화살표 아이콘은 사용량 새로고침, 전원 모양 아이콘은 연결 해제입니다.
- 바로가기로 실행되지 않으면 Java 경로, 바로가기 대상·인수·시작 위치, `lib` 폴더를 확인하세요.
- CLI를 찾지 못하면 해당 CLI 설치 위치와 PATH 또는 위 사용자 지정 환경 변수를 확인하세요.
- 인증·네트워크·사용량 조회 오류는 각 계정 카드의 안내를 확인하세요. 다른 서비스는 독립적으로 연결합니다.

## 체크섬 및 휴먼 테스트

Release Assets의 `SHA256SUMS.txt`와 다운로드한 ZIP의 SHA-256을 비교할 수 있습니다.

```powershell
Get-FileHash -LiteralPath .\AI-Office-Release-1.0.1-windows-x64.zip -Algorithm SHA256
```

이번 배포 작업에서는 AI가 앱 실행·로그인·자동 테스트를 수행하지 않았습니다. 사용자가 직접 아래 항목을 확인해 주세요.

- 바로가기로 실행했을 때 앱의 콘솔 창이 추가로 나타나지 않는지
- 저장된 인증이 유효하면 두 서비스가 연결되고 사용량이 자동 조회되는지
- 추가 브라우저 인증, 연결 해제, 수동 새로고침이 동작하는지
- CLI 미설치·네트워크 오류 시 안내가 표시되는지
- 창 크기에 맞춰 카드 배치가 바뀌고 스크롤이 가능한지
