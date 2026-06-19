# Equilibrium Site - 에이전트 개발 가이드

## 📋 프로젝트 개요
Claude Code Project Structure를 기반으로 하는 에이전트 개발 프로젝트입니다.

---

## 🚀 에이전트 개발 단계

### 1단계: 프로젝트 기초 설정
**목표**: Claude Code 개발 환경 초기화

- [ ] **CLAUDE.md 작성** (현재 파일)
  - 프로젝트 개요 및 아키텍처 문서화
  - 개발 규칙 및 컨벤션 정의

- [ ] **settings.json 구성** (`claude/settings.json`)
  - 프로젝트별 설정 정의
  - 권한 및 도구 접근 설정
  - 모델 선택 및 훅 정의

- [ ] **MCP 서버 설정** (`.mcp.json`)
  - GitHub, Jira, Slack 등 외부 서비스 연동
  - API 키 및 인증 정보 구성

---

### 2단계: 개발 규칙 수립
**목표**: 일관된 코드 품질 유지

**파일 위치**: `claude/rules/`

- [ ] **code-style.md**
  - 코딩 스타일 가이드
  - 네이밍 컨벤션
  - 주석 작성 규칙

- [ ] **testing.md**
  - 테스트 작성 표준
  - 테스트 커버리지 요구사항
  - 테스트 실행 방법

- [ ] **api-conventions.md**
  - API 설계 가이드
  - 요청/응답 형식
  - 에러 처리 규칙

---

### 3단계: 커맨드 자동화
**목표**: 반복적인 워크플로우 자동화

**파일 위치**: `claude/commands/`

- [ ] **review.md**
  - 코드 리뷰 프로세스 정의
  - 리뷰 체크리스트

- [ ] **fix-issue.md**
  - 이슈 해결 워크플로우
  - 자동 수정 스크립트

---

### 4단계: 스킬 개발
**목표**: 작업 컨텍스트별 자동 실행 기능

**파일 위치**: `claude/skills/`

**스킬 유형**:
1. **배포 스킬** (`deploy/`)
   - `SKILL.md`: 배포 자동화 설명
   - `deploy-config.md`: 배포 환경 설정

2. **프로젝트별 스킬** (필요시 추가)
   - 각 프로젝트의 고유 작업 자동화

**개발 프로세스**:
- 스킬 이름 정의 (예: `deploy`, `test-integration`)
- 트리거 조건 설정
- 실행 스크립트 작성

---

### 5단계: 에이전트 생성
**목표**: 특화된 하위 에이전트 개발

**파일 위치**: `claude/agents/`

**에이전트 유형**:

1. **코드 리뷰어** (`code-reviewer.md`)
   - 역할: 코드 품질 검토
   - 도구: 특정 코드 검사 도구
   - 모델: 전문 분석을 위한 최적 모델

2. **보안 감시자** (`security-auditor.md`)
   - 역할: 보안 취약점 검사
   - 도구: 보안 스캔 도구
   - 모델: 보안 분석 전문 모델

3. **커스텀 에이전트** (필요시)
   - 프로젝트 특화 작업 담당
   - 분리된 컨텍스트 윈도우 사용

**에이전트 개발 체크리스트**:
- [ ] 역할 및 책임 정의
- [ ] 사용 가능한 도구 목록 작성
- [ ] 모델 및 파라미터 설정
- [ ] 입출력 형식 정의

---

### 6단계: 훅 설정
**목표**: 이벤트 기반 자동 실행 스크립트

**파일 위치**: `claude/hooks/`

**훅 유형**:

1. **Pre-commit 훅**
   - 커밋 전 코드 검증
   - 린팅 및 포맷팅 자동 실행

2. **Post-tool 훅**
   - 특정 도구 사용 후 자동 실행
   - 상태 검증 및 로깅

3. **Custom 훅**
   - 프로젝트 특화 이벤트 처리

**구현 예시** (`validate-bash.sh`):
```bash
#!/bin/bash
# Pre-commit 검증 스크립트
# - 코드 스타일 검사
# - 테스트 실행
# - 보안 검사
```

---

## 📁 최종 디렉토리 구조

```
equilibrium-site/
├── CLAUDE.md                          # 프로젝트 문서 (필수)
├── CLAUDE.local.md                    # 로컬 오버라이드 (선택)
├── .mcp.json                          # MCP 서버 설정
├── claude/
│   ├── settings.json                  # 프로젝트 설정
│   ├── settings.local.json            # 로컬 오버라이드
│   ├── rules/                         # 개발 규칙
│   │   ├── code-style.md
│   │   ├── testing.md
│   │   └── api-conventions.md
│   ├── commands/                      # 자동화 커맨드
│   │   ├── review.md
│   │   └── fix-issue.md
│   ├── skills/                        # 자동 트리거 스킬
│   │   ├── deploy/
│   │   │   ├── SKILL.md
│   │   │   └── deploy-config.md
│   │   └── [project-name]/
│   ├── agents/                        # 특화 에이전트
│   │   ├── code-reviewer.md
│   │   └── security-auditor.md
│   └── hooks/                         # 이벤트 훅
│       └── validate-bash.sh
└── index.html                         # 프로젝트 파일
```

---

## 🔄 개발 워크플로우

### 에이전트 활성화 순서
1. **기초 설정** (1단계) → 개발 환경 준비
2. **규칙 수립** (2단계) → 품질 기준 정의
3. **커맨드 자동화** (3단계) → 반복 작업 자동화
4. **스킬 개발** (4단계) → 작업 컨텍스트 자동화
5. **에이전트 생성** (5단계) → 전문화된 기능
6. **훅 설정** (6단계) → 이벤트 기반 자동화

### 각 단계별 테스트
- [ ] 설정 파일 유효성 검사
- [ ] 명령어 실행 테스트
- [ ] 에이전트 초기화 테스트
- [ ] 훅 트리거 테스트
- [ ] 통합 워크플로우 테스트

---

## 📚 참고 자료

- **Claude Code 공식 문서**: https://code.claude.com/docs
- **설정 파일 포맷**: `.json` 및 `.md` 형식 사용
- **베스트 프랙티스**:
  - 모듈화: 각 기능을 독립적으로 관리
  - 문서화: 모든 에이전트와 훅에 상세 설명 작성
  - 테스트: 프로덕션 배포 전 충분한 테스트
  - 버전 관리: Git을 통한 변경 추적

---

## ✅ 체크리스트

완료 후 아래 체크리스트를 업데이트하세요:

### Phase 1: 기초 설정
- [ ] CLAUDE.md 작성 완료
- [ ] settings.json 구성 완료
- [ ] .mcp.json 설정 완료

### Phase 2: 개발 규칙
- [ ] code-style.md 작성 완료
- [ ] testing.md 작성 완료
- [ ] api-conventions.md 작성 완료

### Phase 3: 자동화
- [ ] review.md 작성 완료
- [ ] fix-issue.md 작성 완료

### Phase 4: 스킬
- [ ] 배포 스킬 개발 완료
- [ ] 추가 스킬 개발 완료

### Phase 5: 에이전트
- [ ] 코드 리뷰어 에이전트 개발 완료
- [ ] 보안 에이전트 개발 완료
- [ ] 커스텀 에이전트 개발 완료

### Phase 6: 훅
- [ ] Pre-commit 훅 설정 완료
- [ ] Custom 훅 설정 완료
- [ ] 전체 통합 테스트 완료

---

---

## 🤖 에이전트 시스템 (자동 AI 검사)

### 활성 에이전트

#### 1. Code Reviewer 에이전트
**역할**: PR 생성 시 자동으로 코드 리뷰 수행

**검사 항목**:
- ✅ 기능성 검증
- ✅ 코드 품질 (스타일, 네이밍, 복잡도)
- ✅ 테스트 커버리지 (70% 이상)
- ✅ 성능 최적화
- ✅ 보안 기본 검사
- ✅ 문서화 완성도

**자동 실행**:
```
git push origin feature/my-feature
↓
PR 생성
↓
Code Reviewer 에이전트 자동 시작
↓
PR 코멘트로 결과 표시
```

**수동 실행**:
```bash
/code-review              # 현재 변경사항 리뷰
/code-review --pr 123     # 특정 PR 리뷰
```

**리뷰 결과**:
- ✅ Approve: 모든 항목 통과 (병합 가능)
- ⚠️ Request Changes: 개선 필요 사항 코멘트

---

#### 2. Security Auditor 에이전트
**역할**: 보안 취약점 자동 감지 및 보고

**검사 항목**:
- 🔴 Critical: SQL Injection, XSS, 하드코딩 비밀번호
- 🟠 High: 약한 해싱, 입력 검증 부족, CORS 미설정
- 🟡 Medium: 에러 메시지 노출, 로깅 부족
- 🟢 Low: 권장 헤더, 최신 라이브러리

**자동 실행**:
```
커밋 푸시 또는 PR 생성
↓
Security Auditor 에이전트 자동 시작
↓
취약점 발견 시 GitHub 이슈로 보고
```

**수동 실행**:
```bash
/security-review          # 현재 코드 보안 검사
/security-review --pr 123 # 특정 PR 검사
```

**결과**:
- ✅ Pass: 보안 문제 없음
- ⚠️ Issues Found: 취약점 코멘트 표시

---

### 에이전트 실행 흐름

```
개발자 코드 작성
    ↓
커밋 & 푸시 (선택: hooks 검사)
    ↓
PR 생성
    ↓
┌─────────────────────────┐
│ 에이전트 자동 실행      │
├─────────────────────────┤
│ • Code Reviewer         │
│ • Security Auditor      │
└─────────────────────────┘
    ↓
PR 코멘트에 결과 표시
    ↓
개발자 수정 (필요시)
    ↓
모든 검사 통과
    ↓
병합 가능
```

---

### 에이전트 설정

**위치**: `claude/settings.json`

```json
"agents": {
  "code-reviewer": {
    "auto_trigger": true,
    "trigger": "on_pr_created",
    "skip_conditions": ["label:skip-review", "pr:draft"]
  },
  "security-auditor": {
    "auto_trigger": true,
    "trigger": ["on_pr_created", "on_commit_push"],
    "skip_conditions": ["label:skip-security"]
  }
}
```

**에이전트 설정 변경**:
```bash
# 에이전트 자동 실행 비활성화
# settings.json에서 "auto_trigger": false 로 변경

# 또는 PR에 라벨 추가
# GitHub: Add label → "skip-review" 또는 "skip-security"
```

---

### 에이전트 피드백 활용

#### Code Reviewer 코멘트
```
⚠️ High: 테스트 커버리지 부족

파일: src/utils/helper.js
문제: 새로운 함수 calculateTotal() 테스트 없음

수정: testing.md 참고하여 테스트 추가
```

**대응 방법**:
1. 코멘트 읽기
2. 제안된 수정 적용
3. 커밋 및 푸시
4. 에이전트가 자동으로 재검토

#### Security Auditor 코멘트
```
🚨 Critical: SQL Injection 취약점

파일: src/db/queries.js (라인 45)
문제: 직접 SQL 문자열 연결

수정안:
const query = 'SELECT * FROM users WHERE id = $1';
db.query(query, [userId]);
```

**대응 방법**:
1. 즉시 수정 필요 (Critical)
2. 수정 후 푸시
3. 재검사 요청 (자동 또는 수동)

---

### 에이전트 비활성화

특정 PR/커밋에서 에이전트를 건너뛰려면:

```bash
# PR 설명에 추가
[skip-review]
[skip-security]

# 또는 GitHub에서 라벨 추가
# Labels: skip-review, skip-security

# 또는 커밋 메시지
git commit -m "docs: update README

[skip-agents]
"
```

---

## 📞 지원

각 단계별 구현에 대한 자세한 가이드:
- **기초 설정**: `claude/settings.json`, `.mcp.json`
- **개발 규칙**: `claude/rules/`
- **자동화**: `claude/commands/`
- **에이전트**: `claude/agents/` 및 `claude/commands/run-agents.md`
- **배포**: `claude/skills/deploy/`
- **훅**: `claude/hooks/`
