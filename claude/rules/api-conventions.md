# API 설계 컨벤션

## HTTP 메서드

| 메서드 | 용도 | 멱등성 | 안전 |
|--------|------|--------|------|
| GET | 데이터 조회 | ✓ | ✓ |
| POST | 데이터 생성 | ✗ | ✗ |
| PUT | 전체 데이터 수정 | ✓ | ✗ |
| PATCH | 부분 데이터 수정 | ✗ | ✗ |
| DELETE | 데이터 삭제 | ✓ | ✗ |

## URL 구조

### 리소스 중심 설계
```
Good:
  GET    /api/v1/users              // 사용자 목록 조회
  POST   /api/v1/users              // 사용자 생성
  GET    /api/v1/users/:id          // 특정 사용자 조회
  PUT    /api/v1/users/:id          // 사용자 수정
  DELETE /api/v1/users/:id          // 사용자 삭제

Avoid:
  GET    /api/getUser               // 동사 포함
  POST   /api/createUser
  GET    /api/updateUser/:id        // GET으로 수정
```

### 버전 관리
```
/api/v1/users
/api/v2/users
```

- URL에 버전 명시
- 하위호환성 유지 기간 최소 6개월

## 요청/응답 형식

### 요청 헤더
```
Content-Type: application/json
Authorization: Bearer {token}
X-Request-ID: {uuid}
```

### 성공 응답 (2xx)

```json
{
  "success": true,
  "data": {
    "id": 1,
    "name": "John",
    "email": "john@example.com"
  },
  "meta": {
    "timestamp": "2026-06-19T10:30:00Z",
    "requestId": "abc123"
  }
}
```

### 페이지네이션
```json
{
  "success": true,
  "data": [...],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

### 에러 응답 (4xx, 5xx)

```json
{
  "success": false,
  "error": {
    "code": "INVALID_INPUT",
    "message": "사용자를 찾을 수 없습니다",
    "details": [
      {
        "field": "email",
        "issue": "invalid_email_format"
      }
    ]
  },
  "meta": {
    "timestamp": "2026-06-19T10:30:00Z",
    "requestId": "abc123"
  }
}
```

## HTTP 상태 코드

### 성공 (2xx)
| 상태 | 사용 사례 |
|------|---------|
| 200 | 일반적인 성공 응답 |
| 201 | 리소스 생성됨 |
| 204 | No Content (응답 본문 없음) |

### 클라이언트 오류 (4xx)
| 상태 | 사용 사례 |
|------|---------|
| 400 | 잘못된 요청 (유효하지 않은 입력) |
| 401 | 인증 필요 |
| 403 | 인가 실패 (권한 없음) |
| 404 | 리소스 없음 |
| 409 | 충돌 (이미 존재) |
| 422 | 유효하지 않은 데이터 |

### 서버 오류 (5xx)
| 상태 | 사용 사례 |
|------|---------|
| 500 | 서버 내부 오류 |
| 503 | 서비스 일시 불가 |

## 에러 코드 시스템

### 형식
```
[CATEGORY]_[SPECIFIC_ERROR]
```

### 예시
```
// 인증 관련
AUTH_INVALID_TOKEN
AUTH_EXPIRED_TOKEN
AUTH_INSUFFICIENT_PERMISSIONS

// 검증 관련
VALIDATION_INVALID_EMAIL
VALIDATION_MISSING_REQUIRED_FIELD
VALIDATION_INVALID_FORMAT

// 리소스 관련
RESOURCE_NOT_FOUND
RESOURCE_ALREADY_EXISTS
RESOURCE_CONFLICT
```

## 인증 & 인가

### Bearer Token
```
Authorization: Bearer {token}
```

### 토큰 유효기간
- Access Token: 1시간
- Refresh Token: 7일

### 권한 검사
```javascript
// 사용자의 권한 확인
const hasPermission = user.roles.includes('admin');
```

## 요청 검증

모든 입력값 검증:
1. **필수 필드 확인**
2. **데이터 타입 검증**
3. **값의 범위 확인**
4. **형식 검증** (이메일, 전화번호 등)

```javascript
// 예시
const schema = {
  email: { type: 'string', format: 'email', required: true },
  age: { type: 'number', min: 0, max: 150 },
  role: { type: 'string', enum: ['user', 'admin'] }
};
```

## Rate Limiting

### 기본 정책
```
- 일반 사용자: 100 req/hour
- API 키 사용자: 1000 req/hour
- 관리자: 제한 없음
```

### 응답 헤더
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1624084800
```

## CORS 정책

```javascript
const corsOptions = {
  origin: process.env.ALLOWED_ORIGINS?.split(','),
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization']
};
```

## 문서화

### OpenAPI/Swagger 사용
- 모든 엔드포인트 문서화
- 요청/응답 예시 포함
- 자동 문서 생성

```yaml
/api/v1/users/{id}:
  get:
    summary: 사용자 조회
    parameters:
      - name: id
        in: path
        required: true
        schema:
          type: integer
    responses:
      200:
        description: 성공
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/User'
```

## 버전 마이그레이션

### 단계
1. 새 버전 엔드포인트 추가 (예: /api/v2)
2. 기존 버전 (v1) 6개월 지원
3. Deprecation 헤더로 경고
4. 최종 제거

### Deprecation 헤더
```
Deprecation: true
Sunset: Fri, 19 Dec 2026 00:00:00 GMT
Link: </api/v2/users>; rel="successor-version"
```
