# Technical Specification
# SciCalc Pro - 공학용 전자계산기 웹앱

**문서 버전**: 1.0  
**작성일**: 2025-12-23  
**관련 문서**: 
- [PRD.md](file:///c:/Users/user/calculator/calculator/docs/PRD.md)
- [프로젝트 개발 규칙](.agent/rules.md) - **필수 준수**

---

## 1. 기술 스택 개요

### 1.1 프론트엔드 기술

| 기술 | 버전 | 용도 | 선택 이유 |
|------|------|------|-----------|
| **HTML5** | - | 마크업 | 시맨틱 구조, 접근성 |
| **CSS3** | - | 스타일링 | 모던 레이아웃, 애니메이션 |
| **Tailwind CSS** | 3.x (CDN) | CSS 프레임워크 | 빠른 개발, 일관된 디자인 시스템 |
| **Vanilla JavaScript** | ES6+ | 비즈니스 로직 | 의존성 없음, 가벼움, 빠른 성능 |

### 1.2 외부 리소스

```javascript
// 폰트
- Google Fonts: Space Grotesk (300, 400, 500, 600, 700)
- Google Fonts: Noto Sans (300, 400, 500, 600, 700)
- Material Symbols Outlined (아이콘)

// CDN
- Tailwind CSS: https://cdn.tailwindcss.com?plugins=forms,container-queries
```

### 1.3 개발 도구

- **코드 에디터**: VS Code
- **버전 관리**: Git
- **브라우저 DevTools**: Chrome DevTools
- **테스트**: 수동 테스트 + 브라우저 콘솔

---

## 2. 개발 방법론

> **중요**: 이 프로젝트는 다음 두 가지 핵심 원칙을 따릅니다.
> 1. **TDD (Test-Driven Development)**: 코어 로직은 테스트 주도 개발
> 2. **SOLID 원칙**: 객체지향 설계 원칙 준수
> 
> 상세 내용은 [프로젝트 개발 규칙](file:///c:/Users/user/calculator/calculator/.agent/rules.md)을 참조하세요.

### 2.1 TDD 적용 범위

#### 코어 로직 (TDD 필수)
- ✅ 계산 엔진 (`calculator.js`)
- ✅ 수학 함수 (`math-functions.js`)
- ✅ 수식 파서 (`expression-parser.js`)
- ✅ 상태 관리 (`calculator-state.js`)

#### UI 로직 (TDD 제외)
- ❌ DOM 조작 (`ui.js`)
- ❌ 이벤트 핸들러 (`keyboard.js`)

### 2.2 SOLID 원칙 적용

| 원칙 | 적용 방법 |
|------|-----------|
| **SRP** (단일 책임) | 계산, 디스플레이, 히스토리 등 각 클래스는 하나의 책임만 |
| **OCP** (개방-폐쇄) | 새로운 연산 추가 시 기존 코드 수정 없이 확장 |
| **LSP** (리스코프 치환) | 부모 클래스를 자식 클래스로 대체 가능 |
| **ISP** (인터페이스 분리) | 작은 인터페이스로 분리 (Basic, Scientific, Statistics) |
| **DIP** (의존성 역전) | 추상화에 의존, 의존성 주입 패턴 사용 |

### 2.3 테스트 프레임워크

```json
{
  "framework": "Jest",
  "coverage": "90% 이상",
  "testPattern": "AAA (Arrange-Act-Assert)"
}
```

---

## 3. 아키텍처 설계

### 2.1 프로젝트 구조

```
calculator/
├── index.html              # 메인 HTML 파일
├── css/
│   └── styles.css          # 커스텀 CSS (필요시)
├── js/
│   ├── calculator.js       # 계산기 핵심 로직
│   ├── ui.js              # UI 업데이트 및 이벤트 처리
│   ├── keyboard.js        # 키보드 입력 처리
│   └── constants.js       # 상수 정의
├── docs/
│   ├── PRD.md             # 제품 요구사항 문서
│   └── TechSpec.md        # 기술 명세서 (본 문서)
└── README.md              # 프로젝트 설명
```

### 2.2 모듈 구조 (JavaScript)

```mermaid
graph TD
    A[index.html] --> B[calculator.js]
    A --> C[ui.js]
    A --> D[keyboard.js]
    B --> E[constants.js]
    C --> B
    D --> C
    
    style A fill:#137fec,stroke:#fff,color:#fff
    style B fill:#283039,stroke:#fff,color:#fff
    style C fill:#283039,stroke:#fff,color:#fff
    style D fill:#283039,stroke:#fff,color:#fff
    style E fill:#3d4957,stroke:#fff,color:#fff
```

### 2.3 데이터 흐름

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant Calculator
    participant Display
    
    User->>UI: 버튼 클릭/키보드 입력
    UI->>Calculator: 입력 전달
    Calculator->>Calculator: 수식 파싱 및 계산
    Calculator->>Display: 결과 반환
    Display->>UI: 화면 업데이트
    UI->>User: 결과 표시
```

---

## 3. 핵심 컴포넌트 설계

### 3.1 Calculator Engine (`calculator.js`)

#### 3.1.1 상태 관리

```javascript
class Calculator {
    constructor() {
        this.currentValue = '0';      // 현재 디스플레이 값
        this.previousValue = '';      // 이전 값
        this.operation = null;        // 현재 연산자
        this.history = '';            // 계산 히스토리
        this.angleMode = 'DEG';       // 각도 모드 (DEG/RAD)
        this.waitingForOperand = false;
        this.secondMode = false;      // 2nd 모드
    }
}
```

#### 3.1.2 핵심 메서드

| 메서드 | 기능 | 입력 | 출력 |
|--------|------|------|------|
| `inputDigit(digit)` | 숫자 입력 처리 | 0-9, . | void |
| `inputOperator(op)` | 연산자 입력 | +, -, ×, ÷, % | void |
| `calculate()` | 계산 실행 | - | number |
| `clear()` | 전체 초기화 (AC) | - | void |
| `backspace()` | 마지막 문자 삭제 | - | void |
| `inputFunction(fn)` | 함수 입력 | sin, cos, tan, etc. | void |
| `toggleAngleMode()` | 각도 모드 전환 | - | 'DEG' \| 'RAD' |
| `toggleSecondMode()` | 2nd 모드 전환 | - | boolean |

#### 3.1.3 수학 함수 구현

```javascript
const MathFunctions = {
    // 삼각함수
    sin: (x, angleMode) => {
        const rad = angleMode === 'DEG' ? x * Math.PI / 180 : x;
        return Math.sin(rad);
    },
    
    cos: (x, angleMode) => {
        const rad = angleMode === 'DEG' ? x * Math.PI / 180 : x;
        return Math.cos(rad);
    },
    
    tan: (x, angleMode) => {
        const rad = angleMode === 'DEG' ? x * Math.PI / 180 : x;
        return Math.tan(rad);
    },
    
    // 로그함수
    ln: (x) => Math.log(x),
    lg: (x) => Math.log10(x),
    
    // 지수 및 루트
    pow: (x, y) => Math.pow(x, y),
    sqrt: (x) => Math.sqrt(x),
    
    // 기타
    factorial: (n) => {
        if (n < 0) return NaN;
        if (n === 0 || n === 1) return 1;
        let result = 1;
        for (let i = 2; i <= n; i++) {
            result *= i;
        }
        return result;
    },
    
    reciprocal: (x) => 1 / x,
    
    // 상수
    PI: Math.PI,
    E: Math.E
};
```

### 3.2 UI Controller (`ui.js`)

#### 3.2.1 DOM 요소 참조

```javascript
const UIElements = {
    display: {
        main: document.querySelector('#main-display'),
        history: document.querySelector('#history-display'),
        cursor: document.querySelector('#cursor')
    },
    buttons: {
        numbers: document.querySelectorAll('.btn-number'),
        operators: document.querySelectorAll('.btn-operator'),
        functions: document.querySelectorAll('.btn-function'),
        clear: document.querySelector('#btn-clear'),
        backspace: document.querySelector('#btn-backspace'),
        equals: document.querySelector('#btn-equals'),
        angleMode: document.querySelectorAll('.btn-angle-mode')
    }
};
```

#### 3.2.2 이벤트 리스너

```javascript
class UIController {
    constructor(calculator) {
        this.calculator = calculator;
        this.initEventListeners();
    }
    
    initEventListeners() {
        // 숫자 버튼
        this.attachNumberListeners();
        
        // 연산자 버튼
        this.attachOperatorListeners();
        
        // 함수 버튼
        this.attachFunctionListeners();
        
        // 제어 버튼
        this.attachControlListeners();
        
        // 각도 모드 토글
        this.attachAngleModeListeners();
    }
    
    updateDisplay() {
        // 메인 디스플레이 업데이트
        UIElements.display.main.textContent = this.calculator.currentValue;
        
        // 히스토리 업데이트
        UIElements.display.history.textContent = this.calculator.history;
        
        // 커서 애니메이션
        this.animateCursor();
    }
}
```

### 3.3 Keyboard Handler (`keyboard.js`)

#### 3.3.1 키 매핑

```javascript
const KeyMap = {
    // 숫자
    '0': () => calculator.inputDigit('0'),
    '1': () => calculator.inputDigit('1'),
    '2': () => calculator.inputDigit('2'),
    '3': () => calculator.inputDigit('3'),
    '4': () => calculator.inputDigit('4'),
    '5': () => calculator.inputDigit('5'),
    '6': () => calculator.inputDigit('6'),
    '7': () => calculator.inputDigit('7'),
    '8': () => calculator.inputDigit('8'),
    '9': () => calculator.inputDigit('9'),
    '.': () => calculator.inputDigit('.'),
    
    // 연산자
    '+': () => calculator.inputOperator('+'),
    '-': () => calculator.inputOperator('-'),
    '*': () => calculator.inputOperator('×'),
    '/': () => calculator.inputOperator('÷'),
    '%': () => calculator.inputOperator('%'),
    
    // 제어
    'Enter': () => calculator.calculate(),
    'Escape': () => calculator.clear(),
    'Backspace': () => calculator.backspace(),
    
    // 괄호
    '(': () => calculator.inputDigit('('),
    ')': () => calculator.inputDigit(')')
};
```

#### 3.3.2 이벤트 핸들러

```javascript
class KeyboardHandler {
    constructor(calculator, uiController) {
        this.calculator = calculator;
        this.uiController = uiController;
        this.init();
    }
    
    init() {
        document.addEventListener('keydown', (e) => {
            const handler = KeyMap[e.key];
            if (handler) {
                e.preventDefault();
                handler();
                this.uiController.updateDisplay();
            }
        });
    }
}
```

### 3.4 Constants (`constants.js`)

```javascript
// 색상 상수
export const COLORS = {
    primary: '#137fec',
    backgroundLight: '#f6f7f8',
    backgroundDark: '#101922',
    calculatorBody: '#1e2630',
    displayBg: '#111418',
    buttonBg: '#283039',
    numberButton: '#3d4957',
    border: '#283039',
    textPrimary: '#ffffff',
    textSecondary: '#9dabb9',
    error: '#ff6b6b'
};

// 버튼 타입
export const BUTTON_TYPES = {
    NUMBER: 'number',
    OPERATOR: 'operator',
    FUNCTION: 'function',
    CONTROL: 'control'
};

// 각도 모드
export const ANGLE_MODES = {
    DEG: 'DEG',
    RAD: 'RAD'
};

// 에러 메시지
export const ERROR_MESSAGES = {
    DIVISION_BY_ZERO: 'Error: Division by zero',
    INVALID_INPUT: 'Error: Invalid input',
    OVERFLOW: 'Error: Overflow',
    MATH_ERROR: 'Error: Math error'
};
```

---

## 4. 상세 구현 명세

### 4.1 HTML 구조

#### 4.1.1 시맨틱 마크업

```html
<!DOCTYPE html>
<html class="dark" lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SciCalc Pro - 공학용 계산기</title>
    
    <!-- SEO -->
    <meta name="description" content="현대적인 웹 기반 공학용 계산기">
    <meta name="keywords" content="계산기, 공학용, 과학용, calculator">
    
    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@300;400;500;600;700&family=Noto+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet">
    
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#137fec",
                        "background-light": "#f6f7f8",
                        "background-dark": "#101922",
                    },
                    fontFamily: {
                        "display": ["Space Grotesk", "sans-serif"],
                        "body": ["Noto Sans", "sans-serif"],
                    },
                },
            },
        }
    </script>
</head>
<body>
    <!-- 계산기 컨테이너 -->
    <main id="calculator-app">
        <!-- 헤더 -->
        <header id="calculator-header"></header>
        
        <!-- 디스플레이 -->
        <section id="calculator-display"></section>
        
        <!-- 키패드 -->
        <section id="calculator-keypad"></section>
    </main>
    
    <!-- Scripts -->
    <script type="module" src="js/constants.js"></script>
    <script type="module" src="js/calculator.js"></script>
    <script type="module" src="js/ui.js"></script>
    <script type="module" src="js/keyboard.js"></script>
    <script type="module" src="js/main.js"></script>
</body>
</html>
```

#### 4.1.2 접근성 속성

```html
<!-- 버튼 예시 -->
<button 
    id="btn-sin"
    class="btn-function"
    aria-label="사인 함수"
    role="button"
    tabindex="0"
>
    sin
</button>

<!-- 디스플레이 -->
<div 
    id="main-display"
    role="textbox"
    aria-live="polite"
    aria-atomic="true"
>
    0
</div>
```

### 4.2 CSS 스타일링

#### 4.2.1 Tailwind 커스텀 설정

```javascript
tailwind.config = {
    darkMode: "class",
    theme: {
        extend: {
            colors: {
                "primary": "#137fec",
                "background-light": "#f6f7f8",
                "background-dark": "#101922",
            },
            fontFamily: {
                "display": ["Space Grotesk", "sans-serif"],
                "body": ["Noto Sans", "sans-serif"],
            },
            borderRadius: {
                DEFAULT: "0.25rem",
                lg: "0.5rem",
                xl: "0.75rem",
                full: "9999px"
            },
            animation: {
                'cursor-blink': 'blink 1s step-end infinite',
            },
            keyframes: {
                blink: {
                    '0%, 100%': { opacity: '1' },
                    '50%': { opacity: '0' },
                }
            }
        },
    },
}
```

#### 4.2.2 커스텀 CSS (styles.css)

```css
/* 커서 애니메이션 */
.cursor {
    display: inline-block;
    width: 2px;
    height: 1em;
    background-color: var(--primary);
    animation: blink 1s step-end infinite;
}

@keyframes blink {
    0%, 100% { opacity: 1; }
    50% { opacity: 0; }
}

/* 버튼 호버 효과 강화 */
.btn-number:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.btn-equals:hover {
    box-shadow: 0 8px 16px rgba(19, 127, 236, 0.3);
}

/* 버튼 클릭 효과 */
.btn-active {
    transform: scale(0.95);
}

/* 디스플레이 텍스트 오버플로우 처리 */
#main-display {
    overflow-x: auto;
    scrollbar-width: none; /* Firefox */
    -ms-overflow-style: none; /* IE/Edge */
}

#main-display::-webkit-scrollbar {
    display: none; /* Chrome/Safari */
}
```

### 4.3 JavaScript 구현

#### 4.3.1 계산 로직 (Expression Evaluation)

```javascript
class Calculator {
    // 수식 평가 방식: Shunting Yard Algorithm 또는 재귀 하강 파서
    
    evaluateExpression(expression) {
        try {
            // 1. 토큰화
            const tokens = this.tokenize(expression);
            
            // 2. 중위 표기법 -> 후위 표기법 변환
            const postfix = this.infixToPostfix(tokens);
            
            // 3. 후위 표기법 계산
            const result = this.evaluatePostfix(postfix);
            
            return result;
        } catch (error) {
            return ERROR_MESSAGES.MATH_ERROR;
        }
    }
    
    tokenize(expression) {
        // 수식을 토큰으로 분리
        const tokens = [];
        const regex = /(\d+\.?\d*)|([+\-×÷%^()])|([a-z]+)/gi;
        let match;
        
        while ((match = regex.exec(expression)) !== null) {
            tokens.push(match[0]);
        }
        
        return tokens;
    }
    
    infixToPostfix(tokens) {
        // Shunting Yard 알고리즘 구현
        const output = [];
        const operators = [];
        const precedence = {
            '+': 1, '-': 1,
            '×': 2, '÷': 2, '%': 2,
            '^': 3
        };
        
        // ... 알고리즘 구현
        
        return output;
    }
    
    evaluatePostfix(postfix) {
        const stack = [];
        
        for (const token of postfix) {
            if (this.isNumber(token)) {
                stack.push(parseFloat(token));
            } else if (this.isOperator(token)) {
                const b = stack.pop();
                const a = stack.pop();
                stack.push(this.applyOperator(a, b, token));
            } else if (this.isFunction(token)) {
                const arg = stack.pop();
                stack.push(this.applyFunction(token, arg));
            }
        }
        
        return stack[0];
    }
}
```

#### 4.3.2 에러 처리

```javascript
class ErrorHandler {
    static handle(error) {
        if (error instanceof DivisionByZeroError) {
            return ERROR_MESSAGES.DIVISION_BY_ZERO;
        } else if (error instanceof InvalidInputError) {
            return ERROR_MESSAGES.INVALID_INPUT;
        } else if (error instanceof OverflowError) {
            return ERROR_MESSAGES.OVERFLOW;
        } else {
            return ERROR_MESSAGES.MATH_ERROR;
        }
    }
    
    static validate(value) {
        if (isNaN(value)) {
            throw new InvalidInputError();
        }
        if (!isFinite(value)) {
            throw new OverflowError();
        }
        return true;
    }
}
```

#### 4.3.3 상태 관리 패턴

```javascript
// Observer 패턴으로 상태 변화 감지
class CalculatorState {
    constructor() {
        this.state = {
            currentValue: '0',
            previousValue: '',
            operation: null,
            history: '',
            angleMode: 'DEG',
            secondMode: false
        };
        this.observers = [];
    }
    
    subscribe(observer) {
        this.observers.push(observer);
    }
    
    notify() {
        this.observers.forEach(observer => observer.update(this.state));
    }
    
    setState(newState) {
        this.state = { ...this.state, ...newState };
        this.notify();
    }
}
```

---

## 5. 성능 최적화

### 5.1 렌더링 최적화

```javascript
// Debounce 함수로 디스플레이 업데이트 최적화
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

// 사용 예시
const updateDisplay = debounce(() => {
    UIElements.display.main.textContent = calculator.currentValue;
}, 16); // ~60fps
```

### 5.2 메모리 관리

```javascript
// 계산 히스토리 제한
class HistoryManager {
    constructor(maxSize = 10) {
        this.history = [];
        this.maxSize = maxSize;
    }
    
    add(entry) {
        this.history.push(entry);
        if (this.history.length > this.maxSize) {
            this.history.shift(); // 오래된 항목 제거
        }
    }
}
```

### 5.3 이벤트 위임

```javascript
// 개별 버튼 리스너 대신 이벤트 위임 사용
document.querySelector('#calculator-keypad').addEventListener('click', (e) => {
    const button = e.target.closest('button');
    if (!button) return;
    
    const type = button.dataset.type;
    const value = button.dataset.value;
    
    handleButtonClick(type, value);
});
```

---

## 6. 테스트 전략

### 6.1 단위 테스트 (수동)

#### 6.1.1 계산 로직 테스트

```javascript
// 테스트 케이스
const testCases = [
    { input: '2 + 2', expected: 4 },
    { input: '10 - 5', expected: 5 },
    { input: '3 × 4', expected: 12 },
    { input: '15 ÷ 3', expected: 5 },
    { input: 'sin(30)', expected: 0.5, angleMode: 'DEG' },
    { input: 'cos(0)', expected: 1, angleMode: 'DEG' },
    { input: 'ln(e)', expected: 1 },
    { input: '2^3', expected: 8 },
    { input: '√16', expected: 4 },
    { input: '5!', expected: 120 },
];

function runTests() {
    testCases.forEach(({ input, expected, angleMode = 'DEG' }) => {
        calculator.angleMode = angleMode;
        const result = calculator.evaluateExpression(input);
        const passed = Math.abs(result - expected) < 0.0001;
        console.log(`${input} = ${result} (expected: ${expected}) ${passed ? '✓' : '✗'}`);
    });
}
```

#### 6.1.2 UI 테스트 체크리스트 (수동 테스트)

> **중요**: UI 테스트는 자동화하지 않습니다. 아래 항목들을 수동으로 확인합니다.

- [ ] 모든 버튼 클릭 동작 확인
- [ ] 키보드 입력 동작 확인
- [ ] 디스플레이 업데이트 확인
- [ ] 각도 모드 전환 확인
- [ ] 에러 메시지 표시 확인
- [ ] 애니메이션 부드러움 확인

### 6.2 통합 테스트

#### 6.2.1 사용자 시나리오 테스트

```javascript
// 시나리오: 복잡한 수식 계산
function testComplexCalculation() {
    // sin(30) + 0.5 × 124.5
    calculator.clear();
    calculator.inputFunction('sin');
    calculator.inputDigit('(');
    calculator.inputDigit('3');
    calculator.inputDigit('0');
    calculator.inputDigit(')');
    calculator.inputOperator('+');
    calculator.inputDigit('0');
    calculator.inputDigit('.');
    calculator.inputDigit('5');
    calculator.inputOperator('×');
    calculator.inputDigit('1');
    calculator.inputDigit('2');
    calculator.inputDigit('4');
    calculator.inputDigit('.');
    calculator.inputDigit('5');
    const result = calculator.calculate();
    
    console.log('Result:', result);
    // Expected: 0.5 + 62.25 = 62.75
}
```

### 6.3 브라우저 호환성 테스트

| 브라우저 | 버전 | 테스트 항목 |
|---------|------|------------|
| Chrome | 최신 | 모든 기능 |
| Firefox | 최신 | 모든 기능 |
| Safari | 최신 | 모든 기능 |
| Edge | 최신 | 모든 기능 |
| Mobile Safari | iOS 14+ | 터치 인터페이스 |
| Chrome Mobile | Android 10+ | 터치 인터페이스 |

---

## 7. 배포 및 호스팅

### 7.1 배포 전략

**선택된 방식**: GitHub Actions + GitHub Pages

| 구성 요소 | 기술 | 역할 |
|----------|------|------|
| **CI/CD** | GitHub Actions | 자동 빌드 및 배포 |
| **호스팅** | GitHub Pages | 정적 사이트 호스팅 |
| **도메인** | github.io | 기본 도메인 (커스텀 도메인 설정 가능) |

### 7.2 GitHub Actions 워크플로우

#### 7.2.1 워크플로우 파일 구조

```yaml
# .github/workflows/deploy.yml
name: Deploy to GitHub Pages

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: "pages"
  cancel-in-progress: false

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      
      - name: Install dependencies
        run: |
          npm install -g html-minifier terser cssnano-cli
      
      - name: Build
        run: |
          # HTML 압축
          html-minifier --collapse-whitespace --remove-comments \
            --minify-css true --minify-js true \
            index.html -o dist/index.html
          
          # JavaScript 압축
          mkdir -p dist/js
          terser js/calculator.js -o dist/js/calculator.min.js -c -m
          terser js/ui.js -o dist/js/ui.min.js -c -m
          terser js/keyboard.js -o dist/js/keyboard.min.js -c -m
          terser js/constants.js -o dist/js/constants.min.js -c -m
          terser js/main.js -o dist/js/main.min.js -c -m
          
          # CSS 복사 (Tailwind CDN 사용으로 별도 빌드 불필요)
          cp -r css dist/ 2>/dev/null || true
      
      - name: Setup Pages
        uses: actions/configure-pages@v4
      
      - name: Upload artifact
        uses: actions/upload-pages-artifact@v3
        with:
          path: './dist'
  
  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    needs: build
    steps:
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v4
```

#### 7.2.2 간소화된 워크플로우 (정적 파일만)

Vanilla JS 프로젝트이므로 빌드 과정 없이 바로 배포 가능:

```yaml
# .github/workflows/static.yml
name: Deploy static content to Pages

on:
  push:
    branches: ["main"]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: "pages"
  cancel-in-progress: false

jobs:
  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      
      - name: Setup Pages
        uses: actions/configure-pages@v4
      
      - name: Upload artifact
        uses: actions/upload-pages-artifact@v3
        with:
          path: '.'
      
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v4
```

### 7.3 GitHub Pages 설정

#### 7.3.1 저장소 설정

1. GitHub 저장소 생성
2. Settings → Pages 이동
3. Source: **GitHub Actions** 선택
4. 워크플로우 파일 푸시 후 자동 배포

#### 7.3.2 배포 URL

```
기본 URL: https://<username>.github.io/<repository-name>/
예시: https://nohyujin.github.io/calculator/
```

#### 7.3.3 커스텀 도메인 (선택사항)

```
1. DNS 설정에서 CNAME 레코드 추가
2. GitHub Pages 설정에서 Custom domain 입력
3. Enforce HTTPS 활성화
```

### 7.4 배포 프로세스

#### 7.4.1 자동 배포 (권장)

```bash
# 코드 변경 후 푸시
git add .
git commit -m "feat: Add new calculator feature"
git push origin main

# GitHub Actions가 자동으로:
# 1. 코드 체크아웃
# 2. 빌드 (필요시)
# 3. GitHub Pages에 배포
```

#### 7.4.2 수동 배포

```bash
# GitHub Actions 탭에서 "Run workflow" 클릭
# 또는 gh CLI 사용:
gh workflow run deploy.yml
```

### 7.5 성능 최적화

#### 7.5.1 빌드 최적화

```javascript
// package.json (선택사항 - 로컬 빌드용)
{
  "name": "scicalc-pro",
  "version": "1.0.0",
  "scripts": {
    "build": "npm run build:html && npm run build:js",
    "build:html": "html-minifier --collapse-whitespace --remove-comments index.html -o dist/index.html",
    "build:js": "terser js/*.js -o dist/js/bundle.min.js -c -m",
    "serve": "npx serve dist"
  },
  "devDependencies": {
    "html-minifier": "^4.0.0",
    "terser": "^5.26.0"
  }
}
```

#### 7.5.2 캐싱 전략

```html
<!-- index.html에 버전 쿼리 파라미터 추가 -->
<script src="js/calculator.js?v=1.0.0"></script>
<script src="js/ui.js?v=1.0.0"></script>
```

#### 7.5.3 리소스 최적화

```javascript
// 1. CDN 리소스 사용 (이미 적용됨)
// - Tailwind CSS CDN
// - Google Fonts CDN
// - Material Symbols CDN

// 2. 지연 로딩
<script defer src="js/calculator.js"></script>

// 3. 프리로드 (중요 리소스)
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
```

### 7.6 배포 체크리스트

#### 배포 전
- [ ] 모든 기능 테스트 완료
- [ ] 브라우저 호환성 확인
- [ ] 콘솔 에러 없음 확인
- [ ] 성능 측정 (Lighthouse)
- [ ] README.md 작성

#### GitHub 설정
- [ ] 저장소 생성 및 코드 푸시
- [ ] GitHub Actions 워크플로우 파일 추가
- [ ] GitHub Pages 활성화
- [ ] 배포 성공 확인

#### 배포 후
- [ ] 실제 URL에서 동작 확인
- [ ] 모바일 기기 테스트
- [ ] 성능 모니터링
- [ ] 사용자 피드백 수집

---

## 8. 보안 고려사항

### 8.1 입력 검증

```javascript
// XSS 방지
function sanitizeInput(input) {
    // 허용된 문자만 통과
    const allowedChars = /^[0-9+\-×÷%().a-z\s]+$/i;
    if (!allowedChars.test(input)) {
        throw new InvalidInputError();
    }
    return input;
}

// eval() 사용 금지
// ❌ const result = eval(expression);
// ✓ const result = calculator.evaluateExpression(expression);
```

### 8.2 CSP (Content Security Policy)

```html
<meta http-equiv="Content-Security-Policy" 
      content="default-src 'self'; 
               script-src 'self' https://cdn.tailwindcss.com 'unsafe-inline'; 
               style-src 'self' https://fonts.googleapis.com 'unsafe-inline'; 
               font-src 'self' https://fonts.gstatic.com;">
```

---

## 9. 향후 기술 개선 사항

### 9.1 Phase 2 기술 스택

```javascript
// PWA 지원
- Service Worker 등록
- manifest.json 생성
- 오프라인 캐싱

// 상태 관리 라이브러리
- Zustand 또는 Redux (필요시)

// 테스트 프레임워크
- Jest (단위 테스트)
- Playwright (E2E 테스트)
```

### 9.2 Phase 3 고급 기능

```javascript
// 그래프 렌더링
- Chart.js 또는 D3.js

// 복잡한 수식 파싱
- Math.js 라이브러리

// 백엔드 통합 (선택)
- Firebase (사용자 데이터 저장)
- Supabase (히스토리 동기화)
```

---

## 10. 개발 일정

### 10.1 마일스톤

| 단계 | 기간 | 주요 작업 |
|------|------|-----------|
| **Phase 1: 기본 구조** | 1일 | HTML 구조, CSS 스타일링 |
| **Phase 2: 기본 계산** | 1일 | 숫자 입력, 기본 연산 |
| **Phase 3: 공학 함수** | 2일 | 삼각함수, 로그, 지수 |
| **Phase 4: UI/UX** | 1일 | 키보드 지원, 애니메이션 |
| **Phase 5: 테스트** | 1일 | 버그 수정, 최적화 |
| **Phase 6: 배포** | 0.5일 | 호스팅, 문서화 |

**총 예상 기간**: 6.5일

### 10.2 우선순위별 작업

**P0 (필수)**
- [x] 프로젝트 구조 설정
- [ ] HTML 마크업
- [ ] 기본 CSS 스타일링
- [ ] 숫자 입력 및 디스플레이
- [ ] 기본 산술 연산 (+, -, ×, ÷)

**P1 (중요)**
- [ ] 공학 함수 (sin, cos, tan, ln, lg)
- [ ] 각도 모드 전환
- [ ] 키보드 입력
- [ ] 에러 처리

**P2 (선택)**
- [ ] 2nd 모드
- [ ] 계산 히스토리
- [ ] 애니메이션 효과
- [ ] PWA 지원

---

## 11. 참고 자료

### 11.1 기술 문서

- [MDN Web Docs - Math](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math)
- [Tailwind CSS Docs](https://tailwindcss.com/docs)
- [Google Fonts](https://fonts.google.com/)
- [Material Symbols](https://fonts.google.com/icons)

### 11.2 알고리즘

- [Shunting Yard Algorithm](https://en.wikipedia.org/wiki/Shunting_yard_algorithm)
- [Reverse Polish Notation](https://en.wikipedia.org/wiki/Reverse_Polish_notation)

### 11.3 디자인 참고

- [PRD.md](file:///c:/Users/user/calculator/calculator/docs/PRD.md)
- [stitch_design/screen.png](file:///c:/Users/user/calculator/calculator/stitch_design/screen.png)
- [stitch_design/code.html](file:///c:/Users/user/calculator/calculator/stitch_design/code.html)

---

## 부록 A: 코드 스타일 가이드

### A.1 JavaScript 스타일

```javascript
// 네이밍 컨벤션
- 클래스: PascalCase (Calculator, UIController)
- 함수/메서드: camelCase (inputDigit, updateDisplay)
- 상수: UPPER_SNAKE_CASE (ERROR_MESSAGES, ANGLE_MODES)
- 변수: camelCase (currentValue, angleMode)

// 들여쓰기: 4 spaces
// 세미콜론: 사용
// 따옴표: 작은따옴표 (')
```

### A.2 CSS 클래스 네이밍

```css
/* BEM 방식 또는 Tailwind 유틸리티 */
.calculator { }
.calculator__display { }
.calculator__button--primary { }

/* Tailwind 우선 사용 */
class="bg-primary text-white rounded-lg"
```

---

## 부록 B: 디버깅 가이드

### B.1 일반적인 문제 해결

| 문제 | 원인 | 해결 방법 |
|------|------|-----------|
| 계산 결과 부정확 | 부동소수점 오차 | `toFixed()` 또는 반올림 |
| 버튼 클릭 안됨 | 이벤트 리스너 미등록 | DOM 로드 후 등록 확인 |
| 디스플레이 업데이트 안됨 | 상태 동기화 문제 | Observer 패턴 확인 |
| 키보드 입력 안됨 | 이벤트 충돌 | `preventDefault()` 확인 |

### B.2 디버깅 도구

```javascript
// 콘솔 로깅
console.log('Current state:', calculator.state);

// 브레이크포인트
debugger;

// 성능 측정
console.time('calculation');
calculator.calculate();
console.timeEnd('calculation');
```

---

**문서 승인**: 초안  
**다음 단계**: 구현 시작
