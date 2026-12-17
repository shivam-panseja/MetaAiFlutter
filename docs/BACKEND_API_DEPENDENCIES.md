# Backend API Dependencies (`http://localhost:3000/api/v1`)

Verified against the live NestJS OpenAPI specification at `http://localhost:3000/api/docs-json`.

## Environment Configuration

Default development base URL in [app_config.dart](file:///Users/shivam/Desktop/MymetaAiApp/lib/core/config/app_config.dart):
- `http://localhost:3000/api/v1` (override via `--dart-define=API_BASE_URL=...`, e.g., `http://10.0.2.2:3000/api/v1` for Android emulator).

All authenticated requests include:
- `Authorization: Bearer <firebase_id_token>`
- `x-workspace-id: <workspace_id>` (automatically resolved via `/workspaces` and injected by `ApiClient`).

## Live Endpoints Integrated

- **Health**: `GET /health`, `GET /health/ready`
- **Auth**: `POST /auth/verify`, `GET /auth/me`, `POST /auth/logout`
- **Workspaces**: `GET /workspaces`, `POST /workspaces`, `GET /workspaces/:id`, `PATCH /workspaces/:id`
- **Business Profiles**: `GET /business-profiles`, `POST /business-profiles`, `PATCH /business-profiles/:id`, `POST /business-profiles/:id/analyze`, `POST /business-profiles/:id/confirm`
- **Products**: `GET /products`, `POST /products`, `GET /products/categories`, `POST /products/categories`
- **Instagram Integration**: `GET /integrations/instagram/connect?redirectUri=...`, `GET /integrations/instagram/accounts`, `DELETE /integrations/instagram/accounts/:id`, `POST /integrations/instagram/accounts/:id/sync`
- **Audience Research**: `GET /audiences`, `POST /audiences/analyze`, `GET /audiences/opportunities`
- **Trends**: `GET /trends`, `POST /trends/research`, `POST /trends/:id/analyze`
- **Content Recommendations & Approvals**: `GET /content-recommendations`, `POST /content-recommendations/generate`, `POST /content-recommendations/:id/approve`
- **Campaign Strategies**: `GET /campaign-strategies`, `POST /campaign-strategies/generate`, `PATCH /campaign-strategies/:id`
- **Jobs**: `GET /jobs/:id`, `DELETE /jobs/:id`

## Pending Backend Endpoints (Not Yet in OpenAPI Spec)

The following modules have typed Flutter interfaces and graceful fallback handling, awaiting backend implementation:
- Competitor Research: `/research/competitors`, `/research/competitors/analyze`
- Content Calendar: `/content/calendar`, `/content`
- Canva Integration: `/integrations/canva/status`, `/integrations/canva/oauth/initiate`, `/integrations/canva/designs`
- Approval Reject/Edit/Draft: `/approvals/:id/reject`, `/approvals/:id/edit`, `/approvals/:id/draft`
- Notifications & FCM: `/notifications`, `/notifications/preferences`, `/users/me/fcm-token`
- Account Deletion: `DELETE /users/me`
