# Deploy 스킬

## 개요
배포 프로세스를 자동화하는 스킬로, 커밋/태그 생성 시 자동으로 트리거됩니다.

## 스킬 속성

```json
{
  "name": "deploy",
  "trigger": "on_tag_create",
  "description": "자동화된 배포 프로세스",
  "environments": ["staging", "production"],
  "auto_trigger": true,
  "context_isolation": true
}
```

## 트리거 조건

### 자동 트리거
- **태그 생성**: `v*.*.*` 형식의 태그 생성 시 자동 실행
- **브랜치 푸시**: `release/*` 브랜치 푸시 시

### 수동 트리거
```bash
claude deploy --env staging
claude deploy --env production --version v1.0.0
```

## 배포 단계

### 1단계: Pre-deployment 검사
```
✓ Git 저장소 깨끗한 상태 확인
✓ 모든 테스트 통과
✓ 린팅 검사 통과
✓ 빌드 성공
✓ 보안 스캔 통과
```

### 2단계: 버전 확인
```
✓ package.json 버전 일치
✓ 태그 형식 검증 (semantic versioning)
✓ 변경사항 확인
```

### 3단계: 빌드 생성
```bash
npm run build
npm run build:static
```

### 4단계: 배포
```
Staging 배포:
  └─ 테스트 환경에 배포
  └─ 스모크 테스트 실행
  └─ 성능 검사

Production 배포:
  └─ 실제 환경에 배포
  └─ Blue-green 배포 사용
  └─ 헬스 체크 수행
  └─ 롤백 계획 준비
```

### 5단계: Post-deployment 검증
```
✓ 서비스 헬스 체크
✓ 로그 모니터링
✓ 에러율 확인
✓ 성능 메트릭 확인
✓ 배포 알림 발송
```

## 배포 설정

자세한 배포 설정은 [deploy-config.md](./deploy-config.md)를 참조하세요.

## 환경별 배포

### Staging 배포
- 목적: 프로덕션 배포 전 검증
- 빈도: 매 커밋마다
- 검증: 테스트, 스모크 테스트, 성능 검사
- 롤백: 자동 가능

### Production 배포
- 목적: 실제 사용자 서비스
- 빈도: 수동 또는 태그 생성 시
- 검증: 모든 테스트 + 수동 승인
- 롤백: 필요시 즉시 수행

## 롤백 전략

### 자동 롤백 조건
- 헬스 체크 실패 (3회 연속)
- 에러율 > 5%
- 성능 저하 > 50%

### 수동 롤백
```bash
claude deploy:rollback --env production --version v1.0.0
```

## 배포 모니터링

### 실시간 모니터링
```bash
# 배포 상태 확인
claude deploy:status

# 로그 스트리밍
claude deploy:logs --env production --tail 100
```

### 메트릭 확인
- CPU 사용률
- 메모리 사용률
- 응답 시간
- 에러율
- 활성 사용자 수

## 배포 알림

배포 이벤트 발송:
- 배포 시작
- 배포 성공
- 배포 실패
- 롤백 수행

## 트러블슈팅

### 배포 실패
```
1. 로그 확인: claude deploy:logs --env production
2. 원인 파악: Git 상태, 테스트, 빌드 로그
3. 수정: 이슈 해결 후 재배포
4. 롤백 (필요시): claude deploy:rollback
```

### 성능 저하
```
1. 메트릭 확인: 응답 시간, CPU, 메모리
2. 프로파일링: 병목 지점 찾기
3. 수정: 최적화 후 재배포
4. 모니터링: 개선 확인
```

## 체크리스트

### 배포 전
- [ ] 모든 테스트 통과
- [ ] 코드 리뷰 완료
- [ ] 변경 사항 문서화
- [ ] 배포 계획 수립

### 배포 중
- [ ] Pre-deployment 검사 통과
- [ ] 빌드 성공
- [ ] 배포 성공
- [ ] 헬스 체크 통과

### 배포 후
- [ ] 모니터링 설정
- [ ] 로그 확인
- [ ] 사용자 피드백 모니터링
- [ ] 이슈 발생 시 롤백 준비

## 관련 문서
- [배포 설정](./deploy-config.md)
- [이슈 해결 워크플로우](../../commands/fix-issue.md)
- [코드 리뷰](../../commands/review.md)
