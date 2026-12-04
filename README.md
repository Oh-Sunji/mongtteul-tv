# mongtteul-tv

복도 TV용 재생 화면. 시트와 영상은 Apps Script 웹 앱에서 받아 온다.

- 이 저장소는 공개다. 키, 시트·드라이브 주소, Apps Script 주소, 전화번호, 메일 주소를 넣지 않는다. `scripts/check.sh`가 커밋 때(`.githooks`)와 push 때(GitHub Actions) 검사한다.
- `index.html`은 손으로 고치지 않는다. 원본은 비공개 저장소 `mongtteul-scripts/26-11-tv-송출/server`이고, `node build-pages.js <이 폴더>`로 만든다.
- TV 주소는 시트 TV 탭의 "TV 주소"를 그대로 쓴다: `https://oh-sunji.github.io/mongtteul-tv/?api=…&tv=…&k=…`
