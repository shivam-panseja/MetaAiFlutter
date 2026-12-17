# Flutter Mobile App Development Prompt — Instagram AI Marketing Agent

## 1. Project Overview

Build a production-ready Flutter mobile application for an AI-powered Instagram Marketing and Research Agent.

The application will help businesses and creators understand their Instagram audience, research competitors, discover trends, generate content strategies, plan campaigns, and make better marketing decisions using AI.

The application must work with a backend API. All AI processing, Instagram API communication, token management, research, and business logic must be handled by the backend.

**Core principle:** AI can research, analyze, suggest, and prepare actions, but it must NEVER publish, modify, or execute anything on Instagram without explicit user approval.

## 2. Technology Stack

Use the following technologies:

- Flutter (latest stable version)
- Dart
- Riverpod for state management
- Dio for REST API communication
- GoRouter for navigation
- Firebase Authentication for application login
- Flutter Secure Storage for sensitive client-side session data
- Freezed / JSON Serializable for models
- Firebase Cloud Messaging for notifications

Follow Clean Architecture with feature-based modular organization.

## 3. Authentication

There are two separate authentication systems.

### A. Application Authentication

Allow users to:

- Sign up using email.
- Log in using email and password.
- Reset password.
- Maintain authenticated sessions.
- Log out securely.

### B. Instagram Account Connection

Instagram connection must use official Meta OAuth.

Important requirements:

- Never ask users for their Instagram password.
- Support Instagram Professional Business and Creator accounts.
- Do not support personal Instagram accounts for the MVP.
- Open the official Meta authorization flow using an appropriate external browser or secure authentication session.
- Flutter initiates the connection through the backend.
- Backend handles OAuth callback, authorization code exchange, access tokens, refresh/reconnection where supported, permissions, and encrypted token storage.
- Flutter receives the connection result from the backend.
- Display connected account information, connection status, and required permissions.
- Provide disconnect and reconnect functionality.

Never store Instagram access tokens in ordinary local storage.

## 4. Main Application Navigation

Create a modern bottom navigation structure:

1. Dashboard
2. Research
3. Content
4. Campaigns
5. Profile

Use a clean, premium SaaS-style mobile UI.

## 5. Dashboard

Create a dashboard showing:

- Connected Instagram account.
- Instagram username and profile picture.
- Followers and engagement metrics (where available).
- Audience overview.
- Recent account performance.
- Trending topics relevant to the business.
- AI-generated marketing recommendations.
- Pending actions requiring approval.
- Recent research reports.

Include useful loading, empty, error, and disconnected-account states.

## 6. Business Profile and Onboarding

Before generating recommendations, understand the user's business.

Create a multi-step onboarding process.

Collect:

- Business name.
- Business category.
- Business description.
- Products and services.
- Target audience.
- Target geographical location.
- Marketing objectives.
- Monthly marketing budget.
- Competitor Instagram accounts.
- Brand personality and communication tone.

Allow users to update their business information later.

### Important: Multiple Business Categories

Do not assume that businesses and content pages in related niches are the same business.

For example:

- Kitchenware business: Sells cookware, utensils, kitchen accessories, etc.
- Recipe page: Publishes recipes, cooking tutorials, food content, etc.

These are different business/content categories.

However, their audiences may overlap.

The AI should be able to identify:

- Shared audience segments.
- Potential collaboration opportunities.
- Cross-promotion opportunities.
- Different content strategies for each category.

## 7. Instagram Research Module

Create a research section where users can initiate AI research.

Features:

### Audience Research

- Understand audience interests.
- Identify audience segments.
- Discover audience-related content opportunities.
- Analyze available Instagram insights.

### Competitor Research

- Add competitor Instagram usernames.
- View available competitor information.
- Identify content patterns.
- Analyze publicly available engagement information.
- Identify content gaps and opportunities.

Do not attempt unauthorized access to private competitor analytics.

### Trend Discovery

- Discover relevant trends.
- Identify trending topics, formats, and hashtags.
- Explain why a trend is relevant.
- Show supporting references and source links.
- Provide recommendations on how the business can use the trend.

All trend information must have a source or clearly identified evidence. Do not generate fabricated trends or statistics.

## 8. AI Content Strategy Module

Provide AI-generated content recommendations.

For every recommendation, display:

- Content topic.
- Target audience.
- Content objective.
- Suggested format.
- Caption idea.
- Suggested CTA.
- Relevant hashtags.
- Reason behind the recommendation.

### Content Creation Approach

The AI should recommend one of three approaches:

1. Real-face content: Videos, reels, and posts featuring real people.
2. AI-generated content: AI-generated visuals and creative assets.
3. Hybrid content: Combination of real photography/videos and AI-generated visuals.

The AI must recommend the most suitable approach based on the business, audience, available resources, and marketing objectives.

## 9. Content Calendar

Create a calendar where users can:

- View planned content.
- Add content ideas.
- Schedule draft content.
- Track content status.
- View AI-generated suggestions.

Content statuses:

- Idea
- Researching
- Draft
- Awaiting Approval
- Approved
- Published

Do not automatically publish content.

## 10. Canva Integration

Prepare the application for Canva integration.

Allow users to:

- Connect their Canva account.
- Open the Canva design creation flow.
- Create or select designs.
- Associate designs with content ideas.
- Save design references to the campaign/content record.
- Preview available design information.

Use official Canva APIs and OAuth through the backend.

Do not expose Canva client secrets or access tokens in Flutter.

Canva integration should be modular so it can be enabled independently.

## 11. Campaign Management

Allow users to create and manage marketing campaigns.

Campaign details:

- Campaign name.
- Marketing objective.
- Target audience.
- Target product/service.
- Campaign duration.
- Budget.
- Content strategy.
- Expected outcomes.
- Campaign status.

AI should recommend:

- Campaign ideas.
- Content distribution.
- Suggested posting frequency.
- Budget allocation.
- Content formats.
- Audience targeting strategy.
- Performance indicators.

Clearly distinguish AI estimates from actual performance data.

## 12. Approval Workflow — Extremely Important

All AI-generated recommendations must have an approval workflow.

Example:

AI researches a trend → AI recommends a Reel → User reviews the suggestion → User edits it → User approves it → The approved action becomes available for execution.

Provide:

- Approve
- Reject
- Edit
- Save as Draft

Never automatically publish Instagram posts, send messages, modify profiles, or execute campaigns.

The user must explicitly approve any action that changes an external account.

## 13. Notifications

Implement notifications for:

- Research completed.
- New relevant trends discovered.
- New AI recommendations.
- Campaign updates.
- Pending approvals.
- Instagram connection problems.
- Scheduled content reminders.

Use Firebase Cloud Messaging and backend-managed notifications.

## 14. Profile and Settings

Include:

- User profile.
- Business profile.
- Connected Instagram accounts.
- Canva connection.
- Notification preferences.
- Subscription/billing placeholder.
- Privacy settings.
- Account deletion.
- Logout.

## 15. Backend API Integration

The backend is the single source of truth.

Backend architecture target:

- NestJS / TypeScript
- REST API with `/api/v1`
- PostgreSQL
- Prisma ORM
- Redis and BullMQ for background jobs
- Gemini through an AI provider abstraction
- Firebase authentication
- S3-compatible storage

Flutter must consume backend APIs instead of implementing business logic locally.

Use environment-based API configuration:

- Development
- Staging
- Production

Create a centralized API client with:

- Authentication interceptors.
- Request/response handling.
- Token refresh handling where applicable.
- Standardized error handling.
- Request timeout handling.
- Logging without sensitive data.

Do not hardcode API URLs or credentials.

### API Modules to Prepare

- Authentication
- User Profile
- Business Profile
- Instagram OAuth
- Instagram Accounts
- Instagram Insights
- Audience Research
- Competitor Research
- Trend Discovery
- AI Recommendations
- Content Management
- Content Calendar
- Canva Integration
- Campaign Management
- Approval Workflow
- Notifications

Use the actual backend API contract. Do not invent endpoints and assume they exist. If an endpoint is not available, create a clearly documented integration interface and identify the missing backend dependency.

## 16. UI/UX Guidelines

Design the application like a modern AI-powered SaaS product.

Visual direction:

- Minimal and premium.
- Clean typography.
- Consistent spacing.
- Rounded cards.
- Subtle shadows.
- Clear visual hierarchy.
- Professional charts and analytics.
- Light and dark theme support.

Avoid:

- Overcrowded dashboards.
- Too many unnecessary cards.
- Excessive gradients.
- Fake analytics.
- Hardcoded sample business data.
- Unnecessary animations.

Every screen must support:

- Loading state.
- Empty state.
- Error state.
- Success state.
- Responsive layouts.

## 17. Code Architecture

Use feature-based Clean Architecture.

Suggested structure:

lib/
core/
api/
config/
constants/
errors/
navigation/
storage/
theme/
utils/
widgets/

features/
auth/
onboarding/
dashboard/
instagram/
research/
audience/
competitors/
trends/
content/
content_calendar/
canva/
campaigns/
approvals/
notifications/
profile/

Each feature should contain:

- data/
- domain/
- presentation/

Separate API models, domain entities, repositories, providers, and UI widgets.

## 18. Development Phases

### Phase 1 — Foundation

- Flutter project setup.
- Application authentication.
- Navigation.
- Theme.
- API integration.
- Business onboarding.

### Phase 2 — Instagram Connection

- Meta OAuth initiation.
- Instagram connection status.
- Account information.
- Reconnection and disconnection.

### Phase 3 — AI Research

- Dashboard.
- Audience research.
- Competitor research.
- Trend discovery.
- AI recommendations.

### Phase 4 — Content and Campaigns

- Content strategy.
- Content calendar.
- Campaign creation.
- Approval workflow.

### Phase 5 — Integrations

- Canva integration.
- Notifications.
- Performance improvements.

## 19. Important Development Rules

1. Build a real application, not a UI-only prototype.
2. Do not use mock data as production data.
3. Do not put API secrets or Instagram credentials in Flutter.
4. Do not bypass Meta OAuth.
5. Do not assume all Instagram accounts are professional accounts.
6. Do not automatically execute AI recommendations.
7. Do not fabricate analytics, competitors, or trends.
8. Implement proper error handling.
9. Use reusable widgets and maintainable code.

10. Write unit tests for repositories and business logic.

11. Write widget
    for important user flows.
12. Document all backend API dependencies.

## Final Deliverable

Build a complete, maintainable Flutter MVP that allows a user to:

1. Register and log in.
2. Set up their business profile.
3. Connect their Instagram Professional account using Meta OAuth.
4. View their Instagram dashboard.
5. Research their audience and competitors.
6. Discover relevant trends with references.
7. Receive AI-powered content recommendations.
8. Plan marketing campaigns.
9. Create and manage content.
10. Connect Canva for creative design.
11. Review and approve AI recommendations before any external action.

Start by implementing the project foundation and authentication. Then proceed module by module.

Before implementing each module, inspect the existing backend API contract and coordinate the required backend integration rather than assuming endpoints or response structures.
