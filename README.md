# MedSpa iOS App

Native iOS app scaffold for a MedSpa in Miami focused on retention, rebooking, and revenue. Built with Swift 5.9+, SwiftUI, MVVM + Coordinators (lightweight), async/await, and modularized targets.

## Project Structure (SPM Targets)
```
MedSpa
├── Package.swift
├── Sources
│   ├── MedSpaApp
│   │   ├── AppContainer.swift
│   │   ├── AuthFlowView.swift
│   │   ├── BookingFlowView.swift
│   │   ├── ChatView.swift
│   │   ├── DeepLinkParser.swift
│   │   ├── ExtraViews.swift
│   │   ├── HomeView.swift
│   │   ├── MainTabView.swift
│   │   ├── MedSpaApp.swift
│   │   ├── ProfileView.swift
│   │   └── WalletView.swift
│   ├── Core
│   │   ├── AppError.swift
│   │   ├── AppState.swift
│   │   ├── Logger.swift
│   │   ├── Models.swift
│   │   ├── NetworkMonitor.swift
│   │   └── SecureStorage.swift
│   ├── Networking
│   │   ├── APIClient.swift
│   │   └── MockStore.swift
│   ├── Auth
│   │   └── AuthRepository.swift
│   ├── Booking
│   │   └── BookingRepository.swift
│   ├── Payments
│   │   └── PaymentsRepository.swift
│   ├── Memberships
│   │   └── MembershipsRepository.swift
│   ├── Notifications
│   │   └── NotificationsRepository.swift
│   ├── Profile
│   │   └── ProfileRepository.swift
│   ├── BeforeAfter
│   │   └── BeforeAfterRepository.swift
│   ├── Referrals
│   │   └── ReferralsRepository.swift
│   ├── Chat
│   │   └── ChatRepository.swift
│   └── AdminClinic
│       └── AdminClinic.swift
└── Tests
    ├── AuthTests
    ├── BookingTests
    ├── CoreTests
    └── NetworkingTests
```

## Modules / Targets
- **Core**: shared models, app state, errors, Keychain wrapper, logging rules, network monitor.
- **Networking**: URLSession-ready API abstraction + Mock API client/store.
- **Auth**: JWT/OAuth-ready auth repository + token storage.
- **Booking**: services/appointments + rebooking rules.
- **Payments**: mock methods & history; Stripe/Apple Pay ready.
- **Memberships**: plans, status, credits.
- **Notifications**: in-app notification center.
- **Profile**: consents & profile data.
- **BeforeAfter**: personal gallery.
- **Referrals**: code/rewards.
- **Chat**: secure messaging.
- **AdminClinic**: staff role prep (Phase 2).
- **MedSpaApp**: SwiftUI screens + navigation.

## Build & Run
1. Open `Package.swift` in Xcode 15+.
2. Select the `MedSpaApp` scheme.
3. Run on iOS 16+ simulator.

> Note: This scaffold uses a Swift Package layout to keep modules separate. Xcode will build the app as a SwiftUI target.

## Architecture
- **Domain/Data/UI** separation inside each feature via protocols and view models.
- **Repositories**: `AuthRepository`, `BookingRepository`, `PaymentsRepository`, etc.
- **Mock API Layer**: `MockAPIClient` + `MockStore` for all endpoints.
- **AppState**: global state for auth, deep links, offline state.
- **AppError**: centralized error types.

## API Contracts (Mocked)
Base URL: `https://api.medspa.example/v1` (mocked)

### Auth
- `POST /auth/login`
```json
{ "email": "mia.patient@medspa.com", "password": "••••••" }
```
**Response**
```json
{ "token": "mock.jwt.token", "refreshToken": "mock.refresh.token" }
```

- `POST /auth/signup`
```json
{ "email": "new@medspa.com", "password": "••••••", "firstName": "Mia", "lastName": "Lopez" }
```

- `GET /auth/profile`
```json
{ "id": "UUID", "email": "mia.patient@medspa.com", "firstName": "Mia", "lastName": "Lopez", "phone": "305-555-0912", "role": "patient", "referralCode": "MIA305" }
```

### Booking
- `GET /services`
```json
[{ "id": "UUID", "name": "Botox", "category": "toxina", "durationMinutes": 30, "priceFrom": 320, "depositType": { "percentage": 20 } }]
```

- `GET /appointments`
```json
[{ "id": "UUID", "service": { "name": "Botox" }, "scheduledAt": "2024-05-01T10:00:00Z", "status": "upcoming" }]
```

- `POST /appointments`
```json
{ "serviceId": "UUID", "providerId": "UUID", "locationId": "UUID", "scheduledAt": "2024-05-01T10:00:00Z" }
```

### Payments
- `GET /payments/methods`
```json
[{ "id": "UUID", "brand": "Visa", "last4": "4242" }]
```

- `GET /payments/history`
```json
[{ "id": "UUID", "amount": 75, "date": "2024-04-01T00:00:00Z", "description": "Deposit" }]
```

### Memberships
- `GET /membership/status`
```json
{ "plan": { "name": "Plus", "priceMonthly": 169 }, "nextBillingDate": "2024-06-01T00:00:00Z", "credits": 3 }
```

### Notifications
- `GET /notifications`
```json
[{ "title": "Appointment Reminder", "body": "Your Hydrafacial is tomorrow." }]
```

### Before/After
- `GET /beforeafter`
```json
[{ "serviceName": "Botox", "date": "2024-02-01T00:00:00Z", "imageName": "before_after_placeholder" }]
```

### Referrals
- `GET /referrals`
```json
{ "code": "MIA305", "creditsEarned": 2, "referredCount": 4 }
```

### Chat
- `GET /chat/messages`
```json
[{ "sender": "Clinic", "body": "Hi Mia!" }]
```

## Security & Compliance Notes
- Tokens stored in **Keychain** (`KeychainStorage`).
- No PII logged; use `SecureLogger.redacted` for sensitive info.
- Privacy screen applies blur when app is backgrounded.
- Photo access requires explicit consent (handled in UI).
- Prepared for HIPAA-like practices without claiming compliance.

## Testing
Run unit tests in Xcode or via:
```
swift test
```

## Phase 2 Backlog
- Telemedicine + pre/post-op surveys.
- Staff dashboard with schedule + message assignment.
- Full multi-location support with switcher.
- Real payments (Stripe + Apple Pay).
- EHR integration.
- Marketing automation + segmentation.
