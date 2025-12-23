# SciCalc Pro - 공학용 전자계산기

현대적인 웹 기반 공학용 계산기 애플리케이션

## 프로젝트 구조

```
calculator/
├── .github/
│   └── workflows/
│       └── deploy.yml          # GitHub Actions 배포 워크플로우
├── design/                     # 디자인 참고 파일
│   ├── screen.png             # UI 스크린샷
│   ├── code.html              # 참고 코드
│   └── README.md
├── docs/                       # 프로젝트 문서
│   ├── PRD.md                 # 제품 요구사항 문서
│   ├── TechSpec.md            # 기술 명세서
│   ├── rules-tdd.md           # TDD 규칙
│   └── rules-solid.md         # SOLID 원칙
├── js/                         # JavaScript 소스 (예정)
├── tests/                      # 테스트 파일 (예정)
└── index.html                  # 메인 HTML (예정)
```

## 개발 규칙

이 프로젝트는 다음 두 가지 핵심 원칙을 따릅니다:

1. **TDD (Test-Driven Development)**: 코어 로직은 테스트 주도 개발
   - 상세 내용: [docs/rules-tdd.md](docs/rules-tdd.md)

2. **SOLID 원칙**: 객체지향 설계 원칙 준수
   - 상세 내용: [docs/rules-solid.md](docs/rules-solid.md)

## 문서

- [PRD (Product Requirements Document)](docs/PRD.md) - 제품 요구사항
- [Tech Spec (Technical Specification)](docs/TechSpec.md) - 기술 명세
- [Implementation Plan](docs/implementation-plan.md) - 구현 계획 (세부 작업 목록)
- [TDD Rules](docs/rules-tdd.md) - 테스트 주도 개발 규칙
- [SOLID Principles](docs/rules-solid.md) - 객체지향 설계 원칙

## 기술 스택

- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Styling**: Tailwind CSS (CDN)
- **Testing**: Jest
- **CI/CD**: GitHub Actions
- **Hosting**: GitHub Pages

## 시작하기

### 개발 환경 설정

```bash
# 저장소 클론
git clone https://github.com/nohyujin/calculator.git
cd calculator

# 의존성 설치
npm install

# 테스트 실행
npm test

# 로컬 서버 실행
npx serve .
```

### 테스트

```bash
# 모든 테스트 실행
npm test

# Watch 모드
npm run test:watch

# 커버리지 리포트
npm run test:coverage
```

## 배포

main 브랜치에 푸시하면 GitHub Actions가 자동으로 GitHub Pages에 배포합니다.

```bash
git add .
git commit -m "feat: Add new feature"
git push origin main
```

배포 URL: `https://nohyujin.github.io/calculator/`

## 라이선스

MIT License

## 작성자

nohyujin
