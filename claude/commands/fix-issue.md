# 이슈 해결 워크플로우

## 목적
체계적으로 이슈를 분석, 수정, 검증하는 자동화 프로세스

## 이슈 유형별 대응

### 1. Bug (버그)
작동하지 않는 기능 또는 예상치 못한 동작

**처리 과정**:
```
1. 이슈 재현 (버그 확인)
   ├─ 환경 확인 (OS, 브라우저, Node 버전 등)
   ├─ 재현 단계 작성
   └─ 스크린샷/로그 첨부

2. 원인 분석
   ├─ 코드 검토
   ├─ 로그/에러 메시지 확인
   ├─ 관련 테스트 실행
   └─ 최근 변경사항 검토

3. 수정 구현
   ├─ 최소한의 변경
   ├─ 기존 테스트 통과 확인
   └─ 수정 테스트 추가

4. 검증
   ├─ 버그 재현 불가 확인
   ├─ 회귀 테스트 실행
   └─ 릴리스 노트 작성
```

### 2. Feature (기능)
새로운 기능 추가

**처리 과정**:
```
1. 요구사항 분석
   ├─ 기능 명세 작성
   ├─ 사용자 스토리 정의
   └─ 수용 기준 설정

2. 설계
   ├─ API 설계 (api-conventions.md 참고)
   ├─ 데이터 모델 설계
   ├─ 컴포넌트 구조 설계
   └─ 기술 검토

3. 구현
   ├─ code-style.md 준수
   ├─ 모듈별 구현
   ├─ 통합 테스트
   └─ 문서화

4. 검증
   ├─ 수용 기준 충족 확인
   ├─ 성능 테스트
   ├─ 사용성 테스트
   └─ 릴리스 노트 작성
```

### 3. Enhancement (개선)
기존 기능 개선

**처리 과정**:
```
1. 개선 사항 정의
   ├─ 현재 상태 분석
   ├─ 개선 목표 설정
   └─ 영향 범위 파악

2. 구현
   ├─ 하위 호환성 유지
   ├─ 기존 테스트 통과
   └─ 새로운 테스트 추가

3. 검증
   ├─ 성능 개선 측정
   ├─ 부작용 없음 확인
   └─ 문서 업데이트
```

## 작업 브랜치 전략

### 브랜치 네이밍
```
feature/brief-description       # 기능 추가
bugfix/brief-description        # 버그 수정
enhancement/brief-description   # 기능 개선
hotfix/brief-description        # 긴급 수정
```

### 예시
```
feature/user-authentication
bugfix/date-calculation-error
enhancement/api-performance
hotfix/critical-security-patch
```

## 커밋 메시지 컨벤션

### 형식
```
<type>(<scope>): <subject>

<body>

<footer>
```

### Type
- `feat`: 새로운 기능
- `fix`: 버그 수정
- `docs`: 문서 변경
- `style`: 코드 포맷팅 (로직 무관)
- `refactor`: 코드 재구성 (기능 무변)
- `perf`: 성능 개선
- `test`: 테스트 추가/수정
- `chore`: 빌드, 의존성 관리

### 예시
```
fix(auth): resolve token expiration issue

Fixed a bug where JWT tokens were not properly
validated on server restart. Added middleware
to check token expiration before processing requests.

Fixes #123
```

## 수정 단계별 체크리스트

### Step 1: 분석
- [ ] 이슈 상황 완전히 파악
- [ ] 원인 식별
- [ ] 영향 범위 파악
- [ ] 테스트 가능한가

### Step 2: 계획
- [ ] 수정 방법 결정
- [ ] 필요한 테스트 계획
- [ ] 검토 대상 선택
- [ ] 예상 시간 산정

### Step 3: 구현
- [ ] code-style.md 준수
- [ ] 코드 작성
- [ ] 로컬 테스트 통과
- [ ] 린팅/타입 체크 통과

### Step 4: 테스트
- [ ] 단위 테스트 작성
- [ ] 통합 테스트 수행
- [ ] E2E 테스트 통과
- [ ] 성능 영향 확인

### Step 5: 리뷰
- [ ] 자체 검토 (코드 리뷰 규칙 적용)
- [ ] PR 생성
- [ ] 리뷰어 지정
- [ ] 피드백 적용

### Step 6: 병합
- [ ] 모든 체크 통과
- [ ] Approval 획득
- [ ] CI/CD 성공
- [ ] 병합 수행

### Step 7: 배포 후
- [ ] 프로덕션 모니터링
- [ ] 이슈 종료
- [ ] 릴리스 노트 작성
- [ ] 회고 (필요시)

## 자동 수정 스크립트

### 코드 포맷팅 자동화
```bash
# Prettier로 자동 포맷팅
npx prettier --write src/**/*.js

# ESLint 자동 수정
npx eslint src --fix
```

### 테스트 자동 실행
```bash
# 전체 테스트
npm test

# 영향받은 테스트만
npm test -- --onlyChanged

# 커버리지 리포트
npm test -- --coverage
```

## 문제 해결 (Troubleshooting)

### 일반적인 이슈

| 문제 | 해결 방법 |
|------|---------|
| 테스트 실패 | 로그 확인 → 원인 분석 → 수정 |
| 빌드 오류 | 의존성 확인 → 캐시 제거 → 재빌드 |
| 린트 에러 | `npm run lint -- --fix` 실행 |
| 성능 저하 | 프로파일링 도구 사용 → 병목 지점 찾기 |

## 관련 문서

- [코드 스타일](../rules/code-style.md)
- [테스트 가이드](../rules/testing.md)
- [코드 리뷰](./review.md)
