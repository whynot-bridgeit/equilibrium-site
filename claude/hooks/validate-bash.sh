#!/bin/bash

# Claude Code Pre-Commit Validation Hook
# 목적: 커밋 전 코드 품질 검사

set -e

echo "🔍 Pre-commit 검증 시작..."

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 카운터
ERRORS=0
WARNINGS=0

# 1. Git 상태 확인
echo "📝 Git 상태 확인..."
if [[ -n $(git status -s) ]]; then
  echo -e "${RED}❌ Uncommitted changes exist${NC}"
  ERRORS=$((ERRORS + 1))
fi

# 2. 린팅 검사
if command -v npm &> /dev/null; then
  if grep -q '"lint"' package.json 2>/dev/null; then
    echo "🔎 린팅 검사..."
    if npm run lint 2>/dev/null; then
      echo -e "${GREEN}✓ 린팅 검사 통과${NC}"
    else
      echo -e "${RED}❌ 린팅 검사 실패${NC}"
      ERRORS=$((ERRORS + 1))
    fi
  fi
fi

# 3. 타입 체크
if command -v npm &> /dev/null; then
  if grep -q '"type-check"' package.json 2>/dev/null; then
    echo "📋 타입 체크..."
    if npm run type-check 2>/dev/null; then
      echo -e "${GREEN}✓ 타입 체크 통과${NC}"
    else
      echo -e "${YELLOW}⚠️  타입 체크 경고${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi
  fi
fi

# 4. 테스트 실행
if command -v npm &> /dev/null; then
  if grep -q '"test"' package.json 2>/dev/null; then
    echo "🧪 테스트 실행..."
    if npm test 2>/dev/null; then
      echo -e "${GREEN}✓ 테스트 통과${NC}"
    else
      echo -e "${RED}❌ 테스트 실패${NC}"
      ERRORS=$((ERRORS + 1))
    fi
  fi
fi

# 5. 의존성 검사
if command -v npm &> /dev/null; then
  echo "📦 의존성 보안 검사..."
  if npm audit --audit-level=moderate 2>/dev/null; then
    echo -e "${GREEN}✓ 의존성 보안 검사 통과${NC}"
  else
    echo -e "${YELLOW}⚠️  의존성 취약점 발견${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi
fi

# 6. 파일 검사
echo "🔐 민감 파일 검사..."

# .env 파일 검사
if git diff --cached --name-only | grep -q "\.env"; then
  echo -e "${RED}❌ .env 파일이 스테이징되었습니다${NC}"
  ERRORS=$((ERRORS + 1))
fi

# secrets 검사
if git diff --cached | grep -qi "password\|secret\|api.key\|api_key"; then
  echo -e "${RED}❌ 민감한 정보가 포함되어 있을 수 있습니다${NC}"
  ERRORS=$((ERRORS + 1))
fi

# node_modules 검사
if git diff --cached --name-only | grep -q "node_modules/"; then
  echo -e "${RED}❌ node_modules가 포함되었습니다${NC}"
  ERRORS=$((ERRORS + 1))
fi

# 7. 파일 크기 검사
echo "📊 파일 크기 검사..."
LARGE_FILES=$(find . -type f -size +100M 2>/dev/null || true)
if [[ -n "$LARGE_FILES" ]]; then
  echo -e "${YELLOW}⚠️  큰 파일이 있습니다 (100MB 이상)${NC}"
  echo "$LARGE_FILES"
  WARNINGS=$((WARNINGS + 1))
fi

# 결과 출력
echo ""
echo "════════════════════════════════════════"
if [[ $ERRORS -eq 0 ]]; then
  echo -e "${GREEN}✅ 검증 완료: 모든 검사 통과${NC}"

  if [[ $WARNINGS -gt 0 ]]; then
    echo -e "${YELLOW}⚠️  $WARNINGS개의 경고 있음${NC}"
  fi

  exit 0
else
  echo -e "${RED}❌ 검증 실패: $ERRORS개의 오류 있음${NC}"
  echo ""
  echo "다음을 확인하세요:"
  echo "- npm run lint -- --fix    (포맷팅 자동 수정)"
  echo "- npm test                 (테스트 실행)"
  echo "- npm audit fix            (의존성 수정)"
  echo ""
  exit 1
fi
