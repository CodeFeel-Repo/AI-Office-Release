CodeFeel AI Office - Java 런타임 제외 LNK 배포판

다른 PC에서 실행하는 조건
1. Windows 10/11 x64에 Java 17 이상(x64)을 별도로 설치합니다.
2. JAVA_HOME을 해당 PC의 Java 설치 폴더로 설정합니다.
   JAVA_HOME에는 bin이나 javaw.exe를 붙이지 않습니다.
   %JAVA_HOME%\bin\javaw.exe가 존재해야 합니다.
   환경 변수를 새로 설정했다면 로그아웃·로그인하여 탐색기에 적용합니다.
3. 배포 폴더 전체를 복사하거나 ZIP 전체를 압축 해제합니다.
4. 파일 탐색기에서 배포 폴더를 열고 그 안의 CodeFeel AI Office.lnk를 직접 더블클릭합니다.

상대경로의 범위와 제한
- 실행 대상: %JAVA_HOME%\bin\javaw.exe (설치된 Java를 가리키는 환경 변수)
- 앱과 라이브러리: .\CodeFeel-AI-Office.jar, .\lib\... (상대경로)
- 시작 위치: 비워 둡니다. 제작 PC의 배포 폴더를 고정하지 않습니다.
- javaw.exe 자체가 배포 폴더 안에 있는 완전한 파일 상대경로 구성은 아닙니다.
- 상대경로는 호출 시의 작업 폴더에 의존합니다. 탐색기에서 배포 폴더 안의 LNK를 직접 실행하세요.
- LNK만 바탕화면으로 옮기거나 시작 메뉴·작업표시줄에 고정하거나 다른 프로그램에서 호출하면
  작업 폴더가 달라져 JAR를 찾지 못할 수 있습니다. 모든 호출 방식에서의 자동 위치 추적은 보장하지 않습니다.
- 이 경우 바로가기 속성의 시작 위치를 실제 배포 폴더로 설정하면 되지만, 그 설정은 절대경로입니다.

배포 구성
CodeFeel AI Office.lnk : 설치된 javaw.exe 직접 실행
CodeFeel-AI-Office.jar : 앱과 화면 리소스
lib\                  : JavaFX·Gson 필수 라이브러리
Gson-LICENSE.txt       : 라이선스
README.txt            : 안내문
Java 런타임·BAT·CMD·실행용 PS1·EXE는 동봉하지 않습니다. 전체 용량은 약 9MiB입니다.
LNK만 따로 복사하지 말고 앱 JAR와 lib 폴더를 함께 유지하세요.

계정 연결
- ChatGPT: 해당 PC에 공식 Codex CLI 설치 및 ChatGPT 계정 인증
- Gemini: 해당 PC에 최신 공용 Antigravity CLI 설치 및 Google 계정 인증
- Gemini 브라우저가 열리지 않으면 수동 로그인 → 브라우저 인증 → 일회용 코드 입력을 사용합니다.
- 로그인·사용량 조회에는 인터넷 연결이 필요하며 개인 인증 정보는 동봉하지 않습니다.

컴파일·패키징·파일/바로가기 메타데이터 확인만 수행했습니다.
AI는 앱·CLI·인증·전원 명령이나 자동 기능 테스트를 실행하지 않았습니다.
휴먼 테스트: 다른 Windows x64 PC에서 위 조건을 갖춘 뒤 배포 폴더 안의 LNK를 직접 실행하고,
앱 표시·로그인·사용량 조회를 확인하세요. 이동한 폴더에서도 같은 방식으로 직접 확인하세요.
