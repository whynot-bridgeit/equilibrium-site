# 테스트 가이드

## 테스트 철학

- **필수**: 모든 공개 함수는 최소 1개 이상의 테스트 필요
- **커버리지**: 최소 70% 이상 목표
- **속도**: 단위 테스트는 빨라야 함 (보통 ms 단위)

## 테스트 구조

### Unit Tests (단위 테스트)
```
tests/unit/
├── utils/
│   ├── formatter.test.js
│   └── validator.test.js
└── services/
    └── api.test.js
```

**특징**:
- 하나의 함수 또는 모듈만 테스트
- 외부 의존성은 mock 처리
- 실행 시간: < 1초

**예시**:
```javascript
describe('calculateTotal', () => {
  it('should sum all item prices', () => {
    const items = [
      { price: 10 },
      { price: 20 }
    ];
    expect(calculateTotal(items)).toBe(30);
  });

  it('should return 0 for empty list', () => {
    expect(calculateTotal([])).toBe(0);
  });
});
```

### Integration Tests (통합 테스트)
```
tests/integration/
├── api.test.js
└── database.test.js
```

**특징**:
- 여러 모듈 간의 상호작용 테스트
- 실제 또는 테스트 데이터베이스 사용 가능
- 실행 시간: 1-10초

### E2E Tests (엔드-투-엔드 테스트)
```
tests/e2e/
├── user-flow.test.js
└── checkout.test.js
```

**특징**:
- 실제 사용자 경험 시뮬레이션
- 전체 애플리케이션 스택 테스트
- 실행 시간: 10초 이상

## 테스트 작성 체크리스트

### 작성 전
- [ ] 기능 요구사항 명확히 이해
- [ ] 정상 케이스와 에러 케이스 모두 계획
- [ ] Mock 대상 파악

### 작성 중
- [ ] 테스트 이름은 명확하게
- [ ] Arrange-Act-Assert 패턴 사용
- [ ] 한 테스트는 한 가지만 검증

```javascript
// Good - AAA 패턴
it('should return user by id', () => {
  // Arrange
  const userId = 123;
  const expectedUser = { id: 123, name: 'John' };

  // Act
  const result = getUserById(userId);

  // Assert
  expect(result).toEqual(expectedUser);
});
```

### 작성 후
- [ ] 모든 테스트 통과
- [ ] 커버리지 확인 (70% 이상)
- [ ] 테스트 실행 시간 확인

## 테스트 명령어

```bash
# 전체 테스트 실행
npm test

# 특정 파일만 테스트
npm test -- utils.test.js

# Watch 모드 (파일 변경 시 자동 재실행)
npm test -- --watch

# 커버리지 리포트 생성
npm test -- --coverage

# E2E 테스트만 실행
npm run test:e2e
```

## 커버리지 기준

| 항목 | 목표 |
|------|------|
| Statements | 70% |
| Branches | 65% |
| Functions | 70% |
| Lines | 70% |

## Mocking & Stubbing

### Mock 언제 사용하나?
- 외부 API 호출
- 데이터베이스 접근
- 시간 기반 함수 (setTimeout 등)
- 파일 시스템 접근

```javascript
// Mock 예시
jest.mock('../api', () => ({
  fetchUser: jest.fn().mockResolvedValue({
    id: 1,
    name: 'John'
  })
}));
```

## 테스트 실행 순서

1. **Pre-commit**: Unit 테스트만 (빠른 피드백)
2. **CI/CD**: 모든 테스트 (단위 + 통합)
3. **배포 전**: E2E 테스트 포함

## 주의사항

❌ **하지 말 것**:
- 테스트 간 의존성 만들기
- 실제 외부 API 호출
- 시간에 따라 달라지는 테스트
- 테스트에서만 작동하는 코드

✅ **해야 할 것**:
- 각 테스트는 독립적으로 실행 가능
- 결정적인(deterministic) 결과
- 명확한 실패 메시지
- 테스트 데이터 초기화
