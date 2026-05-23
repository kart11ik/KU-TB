# 🏗️ KUTB - Architecture Documentation

## System Architecture

### High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        KUTB Mobile App                       │
│                     (Flutter + Dart)                         │
└─────────────────────────────────────────────────────────────┘
                              │
                              │ Firebase SDK
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      Firebase Backend                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │ Authentication│  │  Firestore   │  │   Cloud      │     │
│  │   (Auth)     │  │  (Database)  │  │  Messaging   │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
└─────────────────────────────────────────────────────────────┘
```

## Application Architecture

### Clean Architecture Pattern

```
┌─────────────────────────────────────────────────────────────┐
│                      Presentation Layer                      │
│  ┌──────────────────────────────────────────────────────┐  │
│  │                    Views (UI)                         │  │
│  │  • Splash Screen    • Dashboard    • Admin Panel     │  │
│  │  • Login/Signup     • Token Booking • Profile        │  │
│  └──────────────────────────────────────────────────────┘  │
│                              │                               │
│                              ▼                               │
│  ┌──────────────────────────────────────────────────────┐  │
│  │              Controllers (GetX)                       │  │
│  │  • AuthController                                     │  │
│  │  • TokenController                                    │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      Business Logic Layer                    │
│  ┌──────────────────────────────────────────────────────┐  │
│  │                   Services                            │  │
│  │  • AuthService                                        │  │
│  │  • TokenService                                       │  │
│  │  • ConnectivityService                                │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                         Data Layer                           │
│  ┌──────────────────────────────────────────────────────┐  │
│  │                    Models                             │  │
│  │  • UserModel                                          │  │
│  │  • TokenModel                                         │  │
│  └──────────────────────────────────────────────────────┘  │
│                              │                               │
│                              ▼                               │
│  ┌──────────────────────────────────────────────────────┐  │
│  │              Firebase Services                        │  │
│  │  • Firebase Auth                                      │  │
│  │  • Cloud Firestore                                    │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## Data Flow

### User Authentication Flow

```
User Input (Login)
      │
      ▼
LoginScreen (View)
      │
      ▼
AuthController
      │
      ▼
AuthService
      │
      ▼
Firebase Authentication
      │
      ▼
Firestore (Get User Data)
      │
      ▼
UserModel
      │
      ▼
Update UI (Dashboard)
```

### Token Booking Flow

```
User Input (Book Token)
      │
      ▼
BookTokenScreen (View)
      │
      ▼
TokenController
      │
      ▼
TokenService
      │
      ├─► Check Active Token
      ├─► Generate Token Number
      ├─► Calculate Queue Position
      └─► Calculate Estimated Time
      │
      ▼
Firestore (Save Token)
      │
      ▼
TokenModel
      │
      ▼
Success Screen (View)
```

### Real-time Updates Flow

```
Firestore Database
      │
      ▼
Stream Listener
      │
      ▼
TokenService
      │
      ▼
TokenController (Observable)
      │
      ▼
UI Auto-Update (Obx Widget)
```

## State Management (GetX)

### Controller Pattern

```dart
// Controller manages state and business logic
class TokenController extends GetxController {
  // Observable state
  final RxList<TokenModel> tokens = <TokenModel>[].obs;
  final RxBool isLoading = false.obs;
  
  // Business methods
  Future<void> bookToken() async {
    isLoading.value = true;
    // Logic here
    isLoading.value = false;
  }
}

// View observes state changes
Obx(() => Text('${controller.tokens.length}'))
```

### Navigation Pattern

```dart
// Named routes
Get.toNamed('/dashboard');

// Direct navigation
Get.to(() => DashboardScreen());

// Replace current screen
Get.off(() => LoginScreen());

// Clear stack and navigate
Get.offAllNamed('/login');
```

## Database Schema

### Firestore Collections

```
firestore/
├── users/
│   └── {userId}/
│       ├── uid: string
│       ├── name: string
│       ├── email: string
│       ├── phone: string
│       ├── role: string
│       └── createdAt: timestamp
│
└── tokens/
    └── {tokenId}/
        ├── tokenId: string
        ├── tokenNumber: string
        ├── userId: string
        ├── name: string
        ├── email: string
        ├── phone: string
        ├── purpose: string
        ├── status: string
        ├── queuePosition: number
        ├── estimatedTime: string
        └── createdAt: timestamp
```

### Relationships

```
User (1) ──────── (Many) Tokens
  │
  └─► One user can have multiple tokens
  └─► One active token per day per user
```

## Security Architecture

### Authentication Flow

```
Client App
    │
    ├─► Sign Up/Login
    │       │
    │       ▼
    │   Firebase Auth
    │       │
    │       ▼
    │   Generate JWT Token
    │       │
    │       ▼
    │   Return User + Token
    │
    └─► All Requests
            │
            ▼
        Include Auth Token
            │
            ▼
        Firestore Security Rules
            │
            ├─► Verify Token
            ├─► Check User Role
            └─► Allow/Deny Access
```

### Security Rules Logic

```javascript
// User can only access own data
allow read, write: if request.auth.uid == userId;

// Admin can access all data
allow read, write: if isAdmin();

// Token creation validation
allow create: if request.auth != null 
              && request.resource.data.userId == request.auth.uid
              && request.resource.data.status == 'pending';
```

## Component Architecture

### Reusable Widgets

```
widgets/
├── CustomButton
│   ├── Props: text, onPressed, isLoading, icon
│   └── Features: Loading state, Icon support
│
└── CustomTextField
    ├── Props: controller, label, hint, validator
    └── Features: Validation, Icons, Multi-line
```

### Screen Components

```
views/
├── auth/
│   ├── LoginScreen
│   │   ├── Email field
│   │   ├── Password field
│   │   └── Login button
│   │
│   └── SignUpScreen
│       ├── Name field
│       ├── Email field
│       ├── Phone field
│       ├── Password fields
│       └── Sign up button
│
├── dashboard/
│   └── DashboardScreen
│       ├── Header (Welcome + Avatar)
│       ├── Stats Cards
│       ├── Book Token Card
│       ├── Quick Actions
│       └── Recent Tokens List
│
├── token/
│   ├── BookTokenScreen
│   │   ├── Form fields
│   │   └── Book button
│   │
│   ├── TokenSuccessScreen
│   │   ├── Success animation
│   │   ├── Token details
│   │   └── Action buttons
│   │
│   └── TokenHistoryScreen
│       └── Token list
│
├── profile/
│   └── ProfileScreen
│       ├── Avatar
│       ├── User details
│       ├── Settings
│       └── Logout button
│
└── admin/
    └── AdminPanelScreen
        ├── Search bar
        ├── Tabs (Today/All)
        └── Token list with actions
```

## Service Architecture

### AuthService

```dart
class AuthService {
  // Dependencies
  FirebaseAuth _auth;
  FirebaseFirestore _firestore;
  
  // Methods
  Future<UserModel?> signUp();
  Future<UserModel?> signIn();
  Future<void> signOut();
  Future<UserModel?> getUserData();
  Future<bool> isLoggedIn();
}
```

### TokenService

```dart
class TokenService {
  // Dependencies
  FirebaseFirestore _firestore;
  
  // Methods
  Future<TokenModel> bookToken();
  Future<bool> hasActiveToken();
  Future<int> getTodayActiveTokensCount();
  Stream<List<TokenModel>> getUserTokens();
  Stream<List<TokenModel>> getAllTokens();
  Future<void> updateTokenStatus();
  
  // Private helpers
  String _generateTokenNumber();
  String _calculateEstimatedTime();
  Future<int> _getQueuePosition();
}
```

## Error Handling

### Error Flow

```
Operation
    │
    ├─► Success
    │       │
    │       └─► Update UI
    │
    └─► Error
            │
            ├─► Catch Exception
            ├─► Log Error
            ├─► Show User-Friendly Message
            └─► Maintain App State
```

### Error Types

```dart
// Firebase Auth Errors
- weak-password
- email-already-in-use
- user-not-found
- wrong-password
- invalid-email

// Firestore Errors
- permission-denied
- not-found
- already-exists
- resource-exhausted

// Network Errors
- no-internet
- timeout
- server-error
```

## Performance Optimization

### Strategies

1. **Lazy Loading**
   ```dart
   ListView.builder() // Only builds visible items
   ```

2. **Caching**
   ```dart
   SharedPreferences // Cache user session
   ```

3. **Pagination**
   ```dart
   // Load tokens in batches
   .limit(20)
   .startAfter(lastDocument)
   ```

4. **Optimistic Updates**
   ```dart
   // Update UI immediately, sync later
   ```

5. **Image Optimization**
   ```dart
   // Use compressed images
   // Lazy load images
   ```

## Scalability Considerations

### Current Capacity

- **Users**: Unlimited (Firebase Auth)
- **Tokens**: Unlimited (Firestore)
- **Concurrent Users**: 100,000+ (Firebase)
- **Real-time Connections**: 100,000+ (Firestore)

### Scaling Strategy

```
Phase 1 (0-1K users)
└─► Current architecture sufficient

Phase 2 (1K-10K users)
├─► Add caching layer
├─► Implement pagination
└─► Optimize queries

Phase 3 (10K-100K users)
├─► Add Cloud Functions
├─► Implement queue system
├─► Add CDN for assets
└─► Database sharding

Phase 4 (100K+ users)
├─► Microservices architecture
├─► Load balancing
├─► Multiple regions
└─► Advanced caching
```

## Testing Architecture

### Test Pyramid

```
        ┌─────────────┐
        │   E2E Tests │  (Few)
        └─────────────┘
      ┌─────────────────┐
      │ Integration Tests│  (Some)
      └─────────────────┘
    ┌─────────────────────┐
    │    Unit Tests       │  (Many)
    └─────────────────────┘
```

### Test Coverage

```dart
// Unit Tests
- Model serialization
- Service methods
- Controller logic
- Utility functions

// Widget Tests
- UI components
- User interactions
- State changes

// Integration Tests
- Authentication flow
- Token booking flow
- Admin operations

// E2E Tests
- Complete user journey
- Critical paths
```

## Deployment Architecture

### Build Pipeline

```
Code Changes
    │
    ▼
Git Commit
    │
    ▼
CI/CD Pipeline
    │
    ├─► Run Tests
    ├─► Build APK/IPA
    ├─► Code Analysis
    └─► Security Scan
    │
    ▼
Deployment
    │
    ├─► Google Play Store
    └─► Apple App Store
```

## Monitoring & Analytics

### Metrics to Track

```
User Metrics
├─► Daily Active Users (DAU)
├─► Monthly Active Users (MAU)
├─► User Retention
└─► Session Duration

Token Metrics
├─► Tokens Booked per Day
├─► Average Queue Time
├─► Completion Rate
└─► Skip Rate

Performance Metrics
├─► App Load Time
├─► Screen Load Time
├─► API Response Time
└─► Crash Rate

Business Metrics
├─► User Growth Rate
├─► Feature Usage
└─► User Satisfaction
```

## Future Architecture Enhancements

### Planned Improvements

1. **Microservices**
   - Separate token service
   - Separate notification service
   - Separate analytics service

2. **Caching Layer**
   - Redis for session management
   - CDN for static assets

3. **Message Queue**
   - RabbitMQ for async operations
   - Better scalability

4. **API Gateway**
   - Centralized API management
   - Rate limiting
   - Request routing

5. **Advanced Features**
   - Machine learning for wait time prediction
   - Chatbot for support
   - Voice commands

---

**Architecture Version**: 1.0.0

**Last Updated**: May 23, 2026

**Maintained By**: Development Team
