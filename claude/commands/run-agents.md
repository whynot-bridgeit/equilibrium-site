# 에이전트 실행 명령어

## 에이전트란?
특화된 역할을 가진 AI 어시스턴트로, 각자의 전문 분야(코드 리뷰, 보안)에서 자동으로 작업을 수행합니다.

## Code Reviewer 에이전트 실행

### 자동 실행 (PR 생성 시)
```bash
git push origin feature/my-feature
# → GitHub에서 PR 생성
# → Code Reviewer 에이전트가 자동으로 검토 시작
# → PR 코멘트로 리뷰 결과 표시
```

### 수동 실행
```bash
# 현재 브랜치의 변경사항 리뷰
/code-review

# 또는 특정 PR 리뷰
/code-review --pr 123
```

### 리뷰 항목
1. **기능성** - 코드가 의도대로 작동하는가?
2. **코드 품질** - 스타일/네이밍/복잡도 검사
3. **테스트** - 커버리지/테스트 품질 확인
4. **성능** - 반복문/API 호출 최적화 확인
5. **보안** - 입력 검증/인증/암호화 확인
6. **문서화** - 주석/API 문서 확인

### 리뷰 결과

#### ✅ Approve (승인)
```
모든 검사 항목 통과:
✓ 모든 테스트 통과
✓ 코드 스타일 준수
✓ 테스트 커버리지 75%
✓ 보안 검사 통과

→ 병합 가능
```

#### ⚠️ Request Changes (수정 필요)
```
다음 항목 개선 필요:

**Critical (P0)**:
1. [보안] SQL Injection 취약점 - line 45

**High (P1)**:
1. [테스트] 커버리지 부족 (65%)

자세한 내용: 각 코멘트 참조
```

---

## Security Auditor 에이전트 실행

### 자동 실행 (PR/커밋 시)
```bash
git commit -m "feat: add user login"
git push origin feature/auth
# → Security Auditor가 자동으로 검사 시작
# → 취약점 발견 시 GitHub 이슈로 보고
```

### 수동 실행
```bash
# 현재 코드 보안 검사
/security-review

# 또는 특정 PR 검사
/security-review --pr 123
```

### 검사 항목 (우선순위)

#### 🔴 Critical (즉시 해결)
```
□ SQL Injection - 직접 SQL 문자열 연결
□ XSS - innerHTML 사용, 이스케이프 안 됨
□ 하드코딩 비밀번호/API 키
□ 약한 해싱 (MD5, SHA1)
□ 인증 없는 보호된 엔드포인트
```

#### 🟠 High (병합 전 해결)
```
□ 불완전한 입력 검증
□ CORS 미설정
□ CSRF 토큰 없음
□ 의존성 취약점 (Critical)
□ 민감 정보 로깅
```

#### 🟡 Medium (권장 해결)
```
□ 에러 메시지에 스택 트레이스 노출
□ 보안 헤더 누락 (CSP, X-Frame-Options)
□ 캐시 제어 정보 부족
□ 암호화 되지 않은 민감 데이터 전송
```

#### 🟢 Low (참고사항)
```
□ 최신 보안 라이브러리 미사용
□ 보안 주석 부족
□ 감사 로깅 부족
```

### 보안 검사 결과

#### ✅ Pass (통과)
```
🔐 보안 검사 통과

발견 사항:
✓ 모든 입력값 검증
✓ SQL Injection 방지
✓ XSS 방지
✓ 의존성 취약점 없음
✓ 인증/인가 적절
✓ 암호화 설정 적절

병합해도 안전합니다.
```

#### ⚠️ Issues Found (문제 발견)
```
🚨 보안 문제 발견

**Critical (P0)**:
1. [SQL Injection] src/db/user.js:45
   직접 SQL 문자열 연결 감지
   
   수정: Parameterized Query 사용
   ```js
   const query = 'SELECT * FROM users WHERE id = $1';
   db.query(query, [userId]);
   ```

**High (P1)**:
2. [XSS] src/components/Profile.js:32
   dangerouslySetInnerHTML 사용
   
   수정: textContent 사용
   ```js
   element.textContent = userData;
   ```

자세한 내용: 각 코멘트 참조
```

---

## 에이전트 체크리스트

### 배포 전 확인

```
Pre-deployment 에이전트 검사:
□ Code Reviewer 통과
  - 기능성 OK
  - 코드 품질 OK
  - 테스트 OK (커버리지 >= 70%)
  - 성능 OK
  - 문서화 OK

□ Security Auditor 통과
  - Critical 취약점 없음
  - High 취약점 없음 (또는 설명 있음)
  - Medium 취약점 없음 (권장)

□ CI/CD 통과
  - 린팅 성공
  - 테스트 성공
  - 빌드 성공
```

### 배포 후 모니터링

```
Post-deployment 체크:
□ 에러율 정상 (< 1%)
□ 성능 정상 (응답 시간 < 500ms)
□ 보안 알림 없음
□ 사용자 피드백 긍정적
```

---

## 에이전트 트리거 설정

### 자동 트리거 (기본 설정)

**Code Reviewer**:
- PR 생성 시 자동 실행
- Draft PR 제외
- 보안 검사 에이전트와 병렬 실행

**Security Auditor**:
- 커밋 푸시 시 자동 실행
- PR 생성 시 자동 실행
- 의존성 파일 변경 시 강화된 검사

### 에이전트 비활성화

만약 특정 PR/커밋에서 에이전트 실행을 건너뛰고 싶다면:

```bash
git commit -m "feat: add feature

[skip-agents]
" --allow-empty

또는 PR 설명에 [skip-review] / [skip-security] 추가
```

---

## 문제 해결

### 에이전트가 실행되지 않는 경우

1. **GitHub 권한 확인**
   ```bash
   # MCP 설정 확인
   cat .mcp.json
   ```

2. **settings.json 확인**
   ```bash
   cat claude/settings.json
   # "auto_trigger": true 인지 확인
   ```

3. **훅 설정 확인**
   ```bash
   git config core.hooksPath
   # claude/hooks 이어야 함
   ```

### 에이전트 결과가 표시되지 않는 경우

1. **PR 페이지 새로고침**
2. **GitHub Conversations 탭 확인**
3. **Checks 탭에서 CI 상태 확인**

---

## 관련 문서

- [Code Reviewer 에이전트](../agents/code-reviewer.md)
- [Security Auditor 에이전트](../agents/security-auditor.md)
- [코드 리뷰](./review.md)
- [이슈 해결](./fix-issue.md)
