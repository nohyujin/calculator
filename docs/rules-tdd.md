# TDD (Test-Driven Development) 규칙

## 적용 범위

### 코어 로직 (TDD 필수 ✅)
- 계산 엔진 (`calculator.js`)
- 수학 함수 (`math-functions.js`)
- 수식 파서 (`expression-parser.js`)
- 상태 관리 (`calculator-state.js`)

### UI 로직 (TDD 제외 ❌)
- DOM 조작 (`ui.js`)
- 이벤트 핸들러 (`keyboard.js`)
- 화면 렌더링

> **중요**: UI 로직은 자동화된 테스트를 작성하지 않습니다. 수동 테스트로만 검증합니다.

---

## TDD 사이클 (Red-Green-Refactor)

```
1. 🔴 RED: 실패하는 테스트 작성
   - 구현하려는 기능의 테스트 케이스 작성
   - 테스트 실행 → 실패 확인

2. 🟢 GREEN: 테스트를 통과하는 최소한의 코드 작성
   - 테스트를 통과시키는 코드 구현
   - 테스트 실행 → 성공 확인

3. 🔵 REFACTOR: 코드 개선
   - 중복 제거, 가독성 향상
   - 테스트 실행 → 여전히 성공 확인
```

---

## 테스트 작성 규칙

### 테스트 파일 구조
```
tests/
├── calculator.test.js          # 계산기 핵심 로직 테스트
├── math-functions.test.js      # 수학 함수 테스트
├── expression-parser.test.js   # 수식 파서 테스트
└── calculator-state.test.js    # 상태 관리 테스트
```

### 테스트 네이밍 컨벤션

```javascript
describe('Calculator', () => {
    describe('add', () => {
        it('should return 4 when adding 2 and 2', () => {
            // 테스트 코드
        });
        
        it('should handle negative numbers', () => {
            // 테스트 코드
        });
        
        it('should throw error for non-numeric input', () => {
            // 테스트 코드
        });
    });
});
```

### AAA 패턴 (Arrange-Act-Assert)

모든 테스트는 AAA 패턴을 따라야 합니다:

```javascript
it('should calculate sine of 30 degrees correctly', () => {
    // Arrange (준비)
    const calculator = new Calculator();
    calculator.setAngleMode('DEG');
    
    // Act (실행)
    const result = calculator.sin(30);
    
    // Assert (검증)
    expect(result).toBeCloseTo(0.5, 5);
});
```

---

## 테스트 커버리지 목표

| 항목 | 목표 |
|------|------|
| **전체 커버리지** | 90% 이상 |
| **코어 로직** | 95% 이상 |
| **엣지 케이스** | 100% (모든 경계값) |
| **에러 처리** | 100% (모든 예외 상황) |

---

## 테스트 케이스 작성 가이드

### 1. 정상 케이스
```javascript
it('should add two positive numbers', () => {
    expect(calculator.add(2, 3)).toBe(5);
});
```

### 2. 경계값 테스트
```javascript
it('should handle zero', () => {
    expect(calculator.add(0, 5)).toBe(5);
});

it('should handle very large numbers', () => {
    expect(calculator.add(1e10, 1e10)).toBe(2e10);
});

it('should handle very small numbers', () => {
    expect(calculator.add(1e-10, 1e-10)).toBe(2e-10);
});
```

### 3. 에러 케이스
```javascript
it('should throw error for division by zero', () => {
    expect(() => calculator.divide(5, 0)).toThrow('Division by zero');
});

it('should throw error for invalid input', () => {
    expect(() => calculator.add('a', 5)).toThrow('Invalid input');
});
```

### 4. 부동소수점 처리
```javascript
it('should handle floating point precision', () => {
    // toBeCloseTo 사용 (정확한 비교 대신)
    expect(calculator.divide(1, 3)).toBeCloseTo(0.333333, 5);
});
```

---

## 테스트 프레임워크: Jest

### 설치
```bash
npm install --save-dev jest @types/jest
```

### 설정 (package.json)
```json
{
  "scripts": {
    "test": "jest",
    "test:watch": "jest --watch",
    "test:coverage": "jest --coverage"
  },
  "jest": {
    "testEnvironment": "node",
    "coverageThreshold": {
      "global": {
        "branches": 90,
        "functions": 90,
        "lines": 90,
        "statements": 90
      }
    },
    "collectCoverageFrom": [
      "js/core/**/*.js",
      "js/utils/**/*.js",
      "!js/ui/**/*.js",
      "!js/main.js"
    ]
  }
}
```

> **주의**: `collectCoverageFrom`에서 UI 관련 파일(`js/ui/**/*.js`)을 명시적으로 제외합니다.

### 실행
```bash
# 모든 테스트 실행
npm test

# Watch 모드 (파일 변경 시 자동 실행)
npm run test:watch

# 커버리지 리포트
npm run test:coverage
```

---

## 개발 워크플로우

### 새 기능 개발 시

1. **테스트 작성** (RED)
   ```javascript
   // tests/calculator.test.js
   it('should calculate factorial of 5', () => {
       expect(calculator.factorial(5)).toBe(120);
   });
   ```
   → 실행 시 실패 확인

2. **최소 구현** (GREEN)
   ```javascript
   // js/calculator.js
   factorial(n) {
       if (n === 0 || n === 1) return 1;
       return n * this.factorial(n - 1);
   }
   ```
   → 테스트 통과 확인

3. **리팩토링** (REFACTOR)
   ```javascript
   // js/calculator.js
   factorial(n) {
       this._validatePositiveInteger(n);
       if (n === 0 || n === 1) return 1;
       
       let result = 1;
       for (let i = 2; i <= n; i++) {
           result *= i;
       }
       return result;
   }
   ```
   → 테스트 여전히 통과 확인

4. **추가 테스트 작성**
   ```javascript
   it('should return 1 for factorial of 0', () => {
       expect(calculator.factorial(0)).toBe(1);
   });
   
   it('should throw error for negative numbers', () => {
       expect(() => calculator.factorial(-5)).toThrow();
   });
   ```

---

## 모킹 (Mocking)

외부 의존성이 있는 경우 모킹을 사용합니다:

```javascript
// Display에 의존하는 경우
describe('CalculatorController', () => {
    it('should display result', () => {
        // Arrange
        const mockDisplay = {
            show: jest.fn()
        };
        const controller = new CalculatorController(mockDisplay);
        
        // Act
        controller.calculate('2 + 2');
        
        // Assert
        expect(mockDisplay.show).toHaveBeenCalledWith(4);
    });
});
```

---

## 테스트 작성 체크리스트

기능 구현 전:
- [ ] 테스트 케이스를 먼저 작성했는가?
- [ ] 정상 케이스를 테스트했는가?
- [ ] 경계값을 테스트했는가?
- [ ] 에러 케이스를 테스트했는가?
- [ ] 테스트가 실패하는 것을 확인했는가?

기능 구현 후:
- [ ] 모든 테스트가 통과하는가?
- [ ] 커버리지가 목표치를 달성했는가?
- [ ] 리팩토링 후에도 테스트가 통과하는가?
- [ ] 불필요한 테스트는 없는가?

---

## 참고 자료

- [Jest Documentation](https://jestjs.io/docs/getting-started)
- [Test Driven Development by Kent Beck](https://www.amazon.com/Test-Driven-Development-Kent-Beck/dp/0321146530)
- [JavaScript Testing Best Practices](https://github.com/goldbergyoni/javascript-testing-best-practices)
