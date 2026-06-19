# 코딩 스타일 가이드

## 개요
Equilibrium Site 프로젝트의 모든 코드는 이 가이드를 따릅니다.

## JavaScript/TypeScript 스타일

### 네이밍 컨벤션
- **변수/함수**: camelCase
  ```javascript
  const userName = "John";
  function calculateTotal() { }
  ```

- **클래스/타입**: PascalCase
  ```javascript
  class UserManager { }
  interface UserProfile { }
  ```

- **상수**: UPPER_SNAKE_CASE (전역 상수의 경우)
  ```javascript
  const API_BASE_URL = "https://api.example.com";
  ```

- **Private 멤버**: underscore prefix (필요시)
  ```javascript
  class Component {
    _privateMethod() { }
  }
  ```

### 파일 구조
- 한 파일은 한 가지 개념만 담당
- 최대 300줄 기준으로 파일 분할
- 관련 파일은 같은 디렉토리에 위치

### 함수 작성
- 함수는 20줄 이내가 이상적
- 함수당 최대 3개의 파라미터
- 복잡한 로직은 helper 함수로 분리

```javascript
// Good
function getUserData(userId) {
  const user = fetchUser(userId);
  return formatUserData(user);
}

// Avoid
function getUserData(userId, includeProfile, includeSettings, format) {
  // 4개 이상의 파라미터
}
```

### 주석 작성
- WHY를 설명하는 주석만 작성
- WHAT은 코드가 설명
- 명확한 변수명/함수명이 최고의 문서

```javascript
// Good - WHY를 설명
// API가 초당 10개 요청까지만 허용하므로 배치 처리
const BATCH_SIZE = 10;

// Avoid - WHAT을 설명 (불필요)
// userId를 증가시킨다
userId++;
```

## HTML/CSS 스타일

### HTML
- Semantic HTML5 사용
- aria-label 제공 (접근성)
- 적절한 heading 구조 유지

### CSS
- BEM 네이밍 규칙 권장
- 미디어 쿼리는 파일 끝에 집중
- 색상값은 변수로 관리

```css
/* Good */
.card {
  padding: var(--spacing-md);
}

.card__title {
  font-size: var(--font-size-lg);
}

/* Avoid */
.card {
  padding: 16px;
}

.cardTitle {
  font-size: 18px;
}
```

## JSON 포맷

- 2칸 들여쓰기 사용
- trailing comma 제거
- 알파벳 순서로 키 정렬 (선택)

## 일반 규칙

### DRY (Don't Repeat Yourself)
- 3번 이상 반복되는 코드는 함수로 추출
- 유틸리티 함수 적극 활용

### KISS (Keep It Simple, Stupid)
- 복잡한 구조 피하기
- 읽기 쉬운 코드가 첫 번째 목표

### 에러 처리
- 모든 비동기 작업에 try-catch 사용
- 사용자 입력은 항상 검증
- 의미 있는 에러 메시지 제공

## 자동 포맷팅

코드 포맷팅은 다음 도구들이 자동으로 처리합니다:
- **Prettier**: JavaScript, JSON, CSS
- **ESLint**: JavaScript 정적 분석
- **Husky**: Git 훅을 통한 자동 검사

커밋 전 자동으로 실행됩니다.
