# Push Notifications (Flutter)

A Flutter project demonstrating how to integrate Firebase Cloud Messaging (FCM) and local notifications for cross-platform push notifications.

## Features

- Receive push notifications via Firebase Cloud Messaging (FCM)
- Display notifications using `flutter_local_notifications`
- Handles notifications in foreground, background, and when app is terminated
- Android and iOS support

---

## Step-by-Step Setup

### 1. Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- A Firebase project ([console](https://console.firebase.google.com/))
- Android Studio or Xcode (for platform builds)

---

### 2. Clone the Repository

```sh
git clone <your-repo-url>
cd push_notifications
```

---

### 3. Install Dependencies

```sh
flutter pub get
```

---

### 4. Firebase Setup

#### Android

1. In the [Firebase Console](https://console.firebase.google.com/), add an Android app with your package name (e.g., `com.example.push_notifications`).
2. Download the `google-services.json` file and place it in `android/app/`.
3. Ensure the following in `android/app/build.gradle.kts`:
    - `id("com.google.gms.google-services")` is applied.
    - The line `apply plugin: 'com.google.gms.google-services'` is present (handled by Kotlin DSL).
4. The default notification channel is set in `AndroidManifest.xml`:
    ```xml
    <meta-data
      android:name="com.google.firebase.messaging.default_notification_channel_id"
      android:value="default_channel"/>
    ```

#### iOS

1. In the Firebase Console, add an iOS app with your bundle identifier (e.g., `com.example.pushNotifications`).
2. Download the `GoogleService-Info.plist` and add it to `ios/Runner/` in Xcode.
3. Enable Push Notifications and Background Modes (Remote notifications) in Xcode project settings.
4. (Optional) Update `Info.plist` for notification permissions if needed.

---

### 5. Platform-Specific Configuration

- **Android:** No extra steps if you followed above.
- **iOS:** Request notification permissions is handled in code, but you must enable capabilities in Xcode.

---

### 6. Run the App

```sh
flutter run
```

---

## How It Works

- On app startup, Firebase is initialized and notification services are set up.
- The app listens for FCM messages in foreground, background, and when opened via a notification.
- When a message is received in the foreground, a local notification is shown.
- The FCM token is logged for testing.

---

## Main Files

- `lib/main.dart`: App entry point, Firebase and notification initialization.
- `lib/notification_service.dart`: Handles notification logic, permissions, and local notification display.

---

## Dependencies

- `firebase_core`
- `firebase_messaging`
- `flutter_local_notifications`
- `firebase_analytics`
- (See `pubspec.yaml` for versions)

---

## Notes

- For production, handle notification payloads and user navigation as needed.
- Test on real devices for push notification delivery.
- For web, additional setup is required (not covered here).

---

## References

- [Firebase Messaging for Flutter](https://firebase.flutter.dev/docs/messaging/overview)
- [Flutter Local Notifications](https://pub.dev/packages/flutter_local_notifications)
