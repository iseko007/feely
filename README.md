# Feely MVP - Project Handover Guide

## 1. Project Overview
**Feely MVP** is a cross-platform mobile application developed using **Flutter**. The application creates a digital ecosystem for interaction between parents and children, featuring gamification, progress tracking, and educational content. It focuses on rewarding positive behavior through a badge and reward system while providing parents with analytical insights.

The codebase is structured to support distinct user roles (Parent, Child, Admin) and relies on **Firebase** for its backend infrastructure.

## 2. Technical Stack
This project uses a modern, scalable tech stack:

*   **Frontend Framework**: [Flutter](https://flutter.dev/) (Dart)
*   **Backend-as-a-Service**: [Firebase](https://firebase.google.com/)
    *   **Authentication**: Firebase Auth (Email, Google, Apple)
    *   **Database**: Cloud Firestore (NoSQL)
    *   **Storage**: Firebase Storage (Media assets)
    *   **AI**: Firebase Vertex AI (Gemini Integration)
    *   **Notifications**: Firebase Cloud Messaging (FCM)
*   **State Management**: `Provider` / `GoRouter` for navigation.
*   **Monetization**: [RevenueCat](https://www.revenuecat.com/) for In-App Purchases.
*   **Internationalization**: Built with localization support (Currently configured for Bulgarian `bg`).

## 3. Key Features
The application is divided into several logical modules:

### 📱 User Roles & Interfaces
The application provides distinct experiences based on the user type, with specialized screens exported via `lib/index.dart`.

*   **Child Interface** (`lib/child/`): 
    *   **Mood Tracking**: Children can check in with their feelings (`ChildMoodCheckinWidget`).
    *   **Activities & Engagement**: Access to activities (`ChildActivitiesWidget`) and a "My Circle" feature (`ChildMyCircleWidget`).
    *   **Gamification**: View earned rewards (`ChildMyRewards`, `ChildAllRewards`) and manage their profile.
    *   **Content**: Child-specific article views (`ChildArticlePage`).

*   **Parent Interface** (`lib/parent/`):
    *   **Dashboard**: Central hub for monitoring child progress (`ParentDashboardWidget`, `ParentHomeWidget`).
    *   **Onboarding**: Dedicated onboarding flow for setting up the family account (`ParentOnboardingWidget`).
    *   **Rewards Management**: Tools to approve or view rewards (`ParentRewardsWidget`, `ParentAllRewardsWidget`).
    *   **Profile**: Management of family settings (`ParentProfileWidget`, `AddChildWidget`).
    *   **Monetization**: Premium features protected by a Paywall (`PaywallNewWidget`).

*   **Admin/Content** (`lib/admin_articles/`, `lib/user_articles/`):
    *   Complete CMS for creating and editing articles (`AdminAddArticlePageWidget`, `AdminEditArticlePageWidget`).

### 🏆 Gamification & Rewards
*   **Badges System**: Defined in `badge_definitions` and tracked in `claimed_badges`.
*   **Rewards**: Users can earn and redeem rewards (`rewards_record`).
*   **Virtual Currency**: Transaction tracking system (`transactions_record`).

### 🤖 AI & Analytics
*   **AI Agents**: Integration with Vertex AI (`lib/backend/ai_agents/`) to potentially generate content, tips, or summaries.
*   **Reporting**: Automated generation of `child_reports` and periodic summaries.

## 4. Project Structure
The `lib` directory is organized by feature and role, making it easy to navigate:

| Directory | Description |
| :--- | :--- |
| `lib/main.dart` | Application entry point. Initializes Firebase, RevenueCat, and App State. |
| `lib/backend/` | Connecting logic for Firebase. Includes `schema` (Data Models) and `ai_agents`. |
| `lib/auth/` | Authentication logic (Login, Signup, Reset Password). |
| `lib/child/` | UI screens and widgets specific to the **Child** experience. |
| `lib/parent/` | UI screens and widgets specific to the **Parent** experience. |
| `lib/admin_articles/` | Features related to content administration. |
| `lib/custom_code/` | Contains custom-written actions and widgets to extend core functionality. |
| `lib/flutter_flow/` | Utility classes, theme definitions, and internationalization setup. |

## 5. Data Connections (Firestore Schema)
The application relies on the following key Firestore collections:
*   `users`: Core user profiles.
*   `articles` / `user_articles`: Feed content.
*   `daily_summary` / `weekly_summary` / `monthly_summary`: Analytical data records.
*   `rewards` / `transactions` / `claimed_badges`: Gamification data.
*   `login_codes`: Mechanism for linking or authenticating specific sessions (likely for children).
*   `parent_tips`: Educational content for parents.

## 6. Setup & Configuration

### Prerequisites
*   **Flutter SDK**: Version `>=3.0.0 <4.0.0`
*   **CocoaPods**: For iOS dependency management.

### Environment Management
The project relies on specific configuration files for Firebase connectivity. Ensure these files are present before building:
*   **iOS**: `ios/Runner/GoogleService-Info.plist`
*   **Android**: `android/app/google-services.json`

### RevenueCat
In-App Purchases are handled via RevenueCat. The API Keys are initialized in `main.dart`:
*   Apple key: `appl_fgwxQLAaeTzfkJYcmLpbqrVoDXb`
*   Google key: `goog_eRLIniLKSuMrrEAWBfkneJcfdxh`
*(Note: Ensure these keys are valid and the user has the appropriate access in the RevenueCat dashboard).*

## 7. How to Run
1.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
2.  **Run on Device/Simulator**:
    ```bash
    flutter run
    ```

## 8. Building for Release

### Android
To create a release bundle for the Play Store:
```bash
flutter build appbundle
```

### iOS
To create an archive for the App Store (requires run on a Mac):
```bash
flutter build ipa
```

## 9. Handover Notes for Developers
*   **Localization**: The app logic for localization is in `lib/flutter_flow/internationalization.dart`. Currently, it defaults to Bulgarian (`bg`). To add more languages, update the `languages()` list and translation maps.
*   **Custom Code**: Look into `lib/custom_code/` for any bespoke logic that sits outside standard widget patterns.
*   **Navigation**: The app uses `GoRouter`. Routes are likely defined in `lib/index.dart` or a dedicated router file (check `main.dart` logic).
