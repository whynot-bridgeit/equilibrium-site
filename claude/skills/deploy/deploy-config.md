# 배포 설정 (Deploy Configuration)

## 환경 변수

### 공통 환경 변수
```bash
NODE_ENV=production
LOG_LEVEL=info
API_TIMEOUT=30000
```

### Staging 환경
```bash
ENVIRONMENT=staging
API_BASE_URL=https://staging-api.example.com
DATABASE_URL=postgres://user:pass@staging-db:5432/equilibrium_staging
CACHE_ENABLED=true
LOG_LEVEL=debug
MONITORING_ENABLED=true
```

### Production 환경
```bash
ENVIRONMENT=production
API_BASE_URL=https://api.example.com
DATABASE_URL=postgres://user:pass@prod-db:5432/equilibrium
CACHE_ENABLED=true
LOG_LEVEL=info
MONITORING_ENABLED=true
BACKUP_ENABLED=true
```

## 배포 서버 설정

### Staging 서버
```json
{
  "host": "staging.example.com",
  "port": 22,
  "user": "deploy",
  "key": "~/.ssh/staging_key",
  "path": "/srv/staging/equilibrium",
  "health_check": "https://staging.example.com/health",
  "metrics": {
    "cpu_threshold": 80,
    "memory_threshold": 85,
    "error_rate_threshold": 5
  }
}
```

### Production 서버
```json
{
  "host": "prod.example.com",
  "port": 22,
  "user": "deploy",
  "key": "~/.ssh/prod_key",
  "path": "/srv/prod/equilibrium",
  "health_check": "https://example.com/health",
  "replicas": 3,
  "metrics": {
    "cpu_threshold": 70,
    "memory_threshold": 75,
    "error_rate_threshold": 2
  }
}
```

## 배포 파이프라인

### 1. Pre-deployment 검사

```bash
#!/bin/bash
set -e

echo "🔍 Pre-deployment 검사 시작..."

# Git 상태 확인
if [[ -n $(git status -s) ]]; then
  echo "❌ Git 저장소가 깨끗하지 않습니다"
  exit 1
fi

# 테스트 실행
echo "🧪 테스트 실행..."
npm test

# 린팅 검사
echo "🔎 린팅 검사..."
npm run lint

# 빌드 검사
echo "🔨 빌드 검사..."
npm run build

# 보안 스캔
echo "🔐 보안 스캔..."
npm audit --audit-level=moderate

echo "✅ 모든 검사 통과!"
```

### 2. 빌드 단계

```bash
#!/bin/bash
echo "🏗️ 빌드 시작..."

# 의존성 설치
npm ci

# 빌드 생성
npm run build

# 정적 자산 생성
npm run build:static

# 빌드 아티팩트 압축
tar -czf build.tar.gz build/ dist/

echo "✅ 빌드 완료"
```

### 3. 배포 단계

#### Staging 배포
```bash
#!/bin/bash
set -e

ENV="staging"
TARGET_HOST="staging.example.com"
TARGET_PATH="/srv/staging/equilibrium"

echo "📦 Staging 배포 시작..."

# 빌드 아티팩트 전송
scp -i ~/.ssh/staging_key build.tar.gz deploy@${TARGET_HOST}:${TARGET_PATH}/

# 배포 실행
ssh -i ~/.ssh/staging_key deploy@${TARGET_HOST} << EOF
  cd ${TARGET_PATH}
  tar -xzf build.tar.gz
  npm install --production
  npm run migrate
  pm2 restart equilibrium-staging
EOF

echo "✅ Staging 배포 완료"
```

#### Production 배포 (Blue-Green)
```bash
#!/bin/bash
set -e

ENV="production"
TARGET_HOST="prod.example.com"
BLUE="/srv/prod/equilibrium-blue"
GREEN="/srv/prod/equilibrium-green"

echo "🚀 Production 배포 시작 (Blue-Green)..."

# Green 환경에 배포
ssh -i ~/.ssh/prod_key deploy@${TARGET_HOST} << EOF
  cd ${GREEN}
  tar -xzf build.tar.gz
  npm install --production
  npm run migrate
  npm run seed
EOF

# Green 환경 헬스 체크
echo "🏥 Green 환경 헬스 체크..."
sleep 5
if ! curl -f https://prod-green.example.com/health; then
  echo "❌ Green 환경 헬스 체크 실패"
  exit 1
fi

# 트래픽 전환 (Blue → Green)
ssh -i ~/.ssh/prod_key deploy@${TARGET_HOST} << EOF
  # Nginx 설정 변경
  sed -i 's|upstream equilibrium_backend.*|upstream equilibrium_backend { server localhost:3001; }|' /etc/nginx/sites-available/prod
  nginx -t && systemctl reload nginx
EOF

echo "✅ Production 배포 완료 (Blue-Green 전환)"
```

### 4. Post-deployment 검증

```bash
#!/bin/bash
echo "✅ Post-deployment 검증..."

# 헬스 체크
for i in {1..3}; do
  if curl -f "${HEALTH_CHECK_URL}"; then
    echo "✓ 헬스 체크 통과"
    break
  fi
  echo "재시도 $i/3..."
  sleep 10
done

# 스모크 테스트
echo "🧪 스모크 테스트 실행..."
npm run test:smoke

# 성능 메트릭 확인
echo "📊 성능 메트릭 확인..."
curl -s "${METRICS_URL}/api/metrics" | jq '.'

echo "✅ 모든 검증 완료"
```

## 자동 롤백 설정

```json
{
  "rollback": {
    "auto_enabled": true,
    "triggers": [
      {
        "metric": "error_rate",
        "threshold": 5,
        "duration": "5m"
      },
      {
        "metric": "response_time",
        "threshold": 5000,
        "duration": "5m"
      },
      {
        "metric": "cpu",
        "threshold": 90,
        "duration": "3m"
      },
      {
        "metric": "memory",
        "threshold": 90,
        "duration": "3m"
      }
    ],
    "max_attempts": 3,
    "notification": {
      "slack": true,
      "email": true
    }
  }
}
```

## 모니터링 및 알림

### Datadog 통합
```json
{
  "monitoring": {
    "provider": "datadog",
    "api_key": "${DATADOG_API_KEY}",
    "app_key": "${DATADOG_APP_KEY}",
    "metrics": [
      "system.cpu.user",
      "system.mem.pct_usable",
      "http.requests.count",
      "http.response.time",
      "errors.count"
    ],
    "dashboards": [
      "staging-overview",
      "production-overview"
    ]
  }
}
```

### Slack 알림
```json
{
  "notifications": {
    "slack": {
      "webhook_url": "${SLACK_WEBHOOK_URL}",
      "channel": "#deployments",
      "events": [
        "deployment_started",
        "deployment_success",
        "deployment_failed",
        "rollback_initiated",
        "health_check_failed"
      ]
    }
  }
}
```

## 배포 체크리스트

### 배포 전
- [ ] 최신 코드 풀 (git pull)
- [ ] 모든 테스트 통과 (npm test)
- [ ] 코드 리뷰 완료
- [ ] 변경 사항 문서화
- [ ] 데이터베이스 마이그레이션 준비
- [ ] 롤백 계획 수립

### Staging 배포
- [ ] Pre-deployment 검사 통과
- [ ] 빌드 성공
- [ ] 배포 성공
- [ ] 헬스 체크 통과
- [ ] 스모크 테스트 실행

### Production 배포
- [ ] Staging 배포 성공 확인
- [ ] Blue-Green 설정 확인
- [ ] Green 환경 검증
- [ ] 트래픽 전환 완료
- [ ] 모니터링 설정

### 배포 후
- [ ] 실시간 모니터링 시작
- [ ] 로그 확인
- [ ] 성능 메트릭 확인
- [ ] 사용자 피드백 모니터링
- [ ] 배포 완료 알림 발송

## 트러블슈팅

| 문제 | 원인 | 해결 방법 |
|------|------|---------|
| 헬스 체크 실패 | 서비스 미시작 | `pm2 logs`, `systemctl status` 확인 |
| 배포 느림 | 네트워크 지연 | 타임아웃 증가, 재배포 |
| 성능 저하 | 리소스 부족 | CPU/메모리 증가, 다시 배포 |
| 데이터 불일치 | 마이그레이션 실패 | 데이터베이스 상태 확인, 롤백 |

## 관련 문서
- [Deploy 스킬](./SKILL.md)
- [이슈 해결 워크플로우](../../commands/fix-issue.md)
