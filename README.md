# Gophish Awareness

승인된 조직 내부에서 피싱 대응 역량을 점검하기 위한 Gophish 기반 보안 인식 훈련 예제입니다.

이 저장소는 안전한 로컬 실행 구성, 자격증명 입력 폼이 없는 교육용 랜딩 페이지, 템플릿 작성 지침과 운영 원칙을 제공합니다. 실제 캠페인은 반드시 조직의 서면 승인과 관련 법규·내부 정책에 따라 운영해야 합니다.

## 안전 설계

- 관리자 화면은 기본적으로 `127.0.0.1`에만 공개됩니다.
- 예제 랜딩 페이지는 비밀번호나 개인정보를 받지 않습니다.
- Gophish DB, 로그, 환경 파일, 인증서와 개인 키는 Git에서 제외됩니다.
- 실제 대상자 명단, SMTP 자격증명, API 키는 포함하지 않습니다.

## 프로젝트 구성

```text
config/config.json                 Gophish 로컬 설정
landing-pages/safe-awareness.html  자격증명 수집 없는 교육 페이지
policies/rules-of-engagement.md    캠페인 운영 원칙
scripts/start.ps1                  Docker 컨테이너 시작
scripts/stop.ps1                   Docker 컨테이너 종료
templates/README.md                안전한 메일 템플릿 가이드
docker-compose.yml                 Docker Compose 구성
```

## 사전 준비

- Windows 10/11
- Docker Desktop
- 승인된 내부 보안 인식 훈련 범위와 대상자

필요하면 `.env.example`을 복사해 `.env`를 만들고 포트를 변경합니다.

```powershell
Copy-Item .env.example .env
```

`.env`는 Git에 포함되지 않습니다.

## 실행

프로젝트 폴더에서 다음 명령을 실행합니다.

```powershell
.\scripts\start.ps1
```

- 관리자 화면: `http://localhost:3333`
- 교육용 랜딩 서버: `http://localhost:8282`

초기 관리자 비밀번호는 컨테이너 로그에서 확인합니다.

```powershell
docker logs gophish-awareness
```

처음 로그인한 직후 관리자 비밀번호를 변경하세요.

## 종료

```powershell
.\scripts\stop.ps1
```

## 교육용 랜딩 페이지 등록

1. Gophish 관리자 화면에서 **Landing Pages**를 엽니다.
2. 새 페이지를 만들고 `landing-pages/safe-awareness.html`의 내용을 붙여 넣습니다.
3. 자격증명 수집 옵션을 활성화하지 않습니다.
4. 승인된 테스트 대상에게만 캠페인을 발송합니다.

## 운영 전 점검

- [ ] 훈련 범위와 대상자에 대한 승인을 받았습니다.
- [ ] 관리자 화면은 로컬 또는 VPN에서만 접근 가능합니다.
- [ ] 실제 비밀번호, OTP, 개인정보를 수집하지 않습니다.
- [ ] 발신 도메인의 SPF, DKIM, DMARC와 TLS 설정을 확인했습니다.
- [ ] 문의 및 신고를 받을 공식 보안 채널을 준비했습니다.
- [ ] 캠페인 종료 후 교육 안내와 데이터 삭제 계획을 마련했습니다.

자세한 운영 기준은 [`policies/rules-of-engagement.md`](policies/rules-of-engagement.md)를 참고하세요.

## 공개 저장소 주의사항

다음 파일은 어떤 경우에도 커밋하지 마세요.

- `data/gophish.db` 및 DB 백업
- `logs/gophish.log`
- `.env`
- 인증서와 개인 키
- 실제 대상자 이메일 목록
- SMTP 계정, API 키, 캠페인 결과

## 참고

- [Gophish 공식 저장소](https://github.com/gophish/gophish)
- [Gophish 공식 문서](https://docs.getgophish.com/)

> 이 프로젝트는 승인된 보안 인식 교육을 위한 예제입니다. 무단 발송, 자격증명 수집 또는 제3자 사칭에 사용해서는 안 됩니다.

