# Daily Wellness Checker

## Project Overview

Daily Wellness Checker is a mobile application developed using Flutter and Dart to help users build and maintain healthy daily habits.

The application provides a personalised dashboard where users can track water consumption, physical exercise, meditation and healthy sleep routines. It integrates Firebase Authentication for user account management, SharedPreferences for local data persistence, the Open-Meteo API for weather-based wellness recommendations, and Android local notifications for configurable daily reminders.

The project demonstrates practical mobile application development skills, including API integration, authentication, state management, data persistence, responsive user interface design and notification management.

## Project Objectives

- Encourage users to maintain healthy daily routines.
- Provide a simple and user-friendly mobile experience.
- Enable users to track their daily habit completion.
- Provide weather-based wellness recommendations.
- Support personalised settings and daily reminders.
- Demonstrate practical Flutter application development skills.

## Key Features

- User registration and login using Firebase Authentication.
- Personalised home dashboard.
- Daily wellness habit tracking.
- Habit completion and progress monitoring.
- Detailed information about healthy habits.
- Add and remove favourite habits.
- Local data persistence using SharedPreferences.
- Real-time weather information using the Open-Meteo API.
- Weather-based wellness recommendations.
- User profile management.
- Light and dark mode.
- Configurable daily reminder notifications.
- Schedule and cancel local notifications.
- Secure user logout.


## Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Mobile application development |
| Dart | Programming language |
| Firebase Authentication | User registration and login |
| SharedPreferences | Local data persistence |
| Open-Meteo API | Real-time weather information |
| HTTP | REST API communication |
| ChangeNotifier | Application state management |
| Flutter Local Notifications | Local notification management |
| Timezone | Daily reminder scheduling |
| Material Design 3 | User interface design |
| Figma | UI/UX prototyping |
| Android Studio | Development and testing |
| Git and GitHub | Version control and documentation |


## Application Architecture

The application follows a modular architecture to improve
code readability, maintainability and reusability.

- Models: Define application data and habit information.
- Screens: Manage individual application pages.
- Services: Handle API requests, settings and notifications.
- Widgets: Provide reusable user interface components.
- Main: Handles application initialisation, authentication
  state and navigation.

### Project Structure

    lib/
    ├── models/
    ├── screens/
    ├── services/
    ├── widgets/
    ├── firebase_options.dart
    └── main.dart

    screenshots/
    android/
    pubspec.yaml
    user_stories.md
    README.md


## User Stories

The application is designed around user requirements,
focusing on accessibility, usability, habit management,
personalisation and daily wellness support.

The complete user stories are available here:

[View User Stories](user_stories.md)



## UI/UX Design

Figma was used to plan the application interface before
implementation. The design focuses on simple navigation,
consistent colours and an accessible user experience.

### Initial Screen Designs

![Figma Initial Designs](screenshots/figma-evidence1.png)

### Additional Feature Designs

![Figma Additional Designs](screenshots/figma-evidence2.png)



## Application Implementation and Evidence

### 1. User Registration

Firebase Authentication allows new users to create an
account using their username, email address and password.
Input validation provides feedback when incorrect
information is entered.

| Registration Screen | Registration Error |
|---|---|
| ![Registration](screenshots/signup_screen_evidence.png) | ![Registration Error](screenshots/signup_error.png) |

### 2. User Login

Registered users can log in using their email address
and password. Invalid credentials are handled through
authentication error messages.

| Login Screen | Login Error |
|---|---|
| ![Login](screenshots/login_screen_evidence.png) | ![Login Error](screenshots/login_error.png) |


### 3. Home Dashboard

The home dashboard displays a personalised welcome
message, daily wellness habits and a progress indicator.
Users can mark habits as completed and add them to
their favourites.

![Home Dashboard](screenshots/home-screen-evidence.png)

### 4. Detail Screen and Navigation

Users can select individual wellness habits to view
additional information and recommendations. Navigation
allows users to return to the dashboard easily.

| Detail Navigation | Detail Screen |
|---|---|
| ![Navigation](screenshots/evidence-detail-navigation.png) | ![Detail Screen](screenshots/evidence-detail-screen.png) |


### 5. Local Data Persistence

SharedPreferences is used to store habit completion,
favourite habits and application settings locally.

Saved information remains available after restarting
the application, improving the user experience and
reducing repeated configuration.

| Stored Data | Persistence Integration |
|---|---|
| ![Persistence](screenshots/evidence-persistence.png) | ![Persistence Integration](screenshots/evidence-integrateScreen-persistence.png) |


### 6. External API Integration

The application integrates the Open-Meteo REST API
to retrieve real-time weather information for Bristol.

Weather conditions, temperature and wind speed are used
to provide relevant wellness recommendations.

The implementation includes loading indicators,
error handling and retry functionality.

![API Integration](screenshots/evidence-api-ux.png)


### 7. Settings Menu

The settings menu provides convenient access to:

- My Profile
- Settings
- Notifications
- About App
- Logout

| Settings Icon | Settings Menu |
|---|---|
| ![Settings Icon](screenshots/evidence-menu-icon.png) | ![Settings Menu](screenshots/evidence-menu-items.png) |

### 8. Settings Screen

The settings screen allows users to personalise their
application experience, including switching between
light and dark themes.

Application preferences are stored locally using
SharedPreferences.

![Settings Screen](screenshots/evidence-settings-screen.png)


### 9. Local Notifications

The application integrates Flutter Local Notifications
to encourage users to maintain healthy daily habits.

Users can enable notifications, select their preferred
reminder time, schedule daily reminders, send immediate
test notifications and cancel scheduled reminders.

The implementation uses Android notification permissions
and timezone-aware scheduling.

#### Implementation Files

- [Notification Service](lib/services/notification_service.dart)
- [Notification Screen](lib/screens/notification_screen.dart)

#### Notification Evidence

| Notification Configuration | Notification Alert |
|---|---|
| ![Configuration](screenshots/evidence-notification-configure.png) | ![Notification Alert](screenshots/evidence-notification-alert.png) |

Local notifications are currently supported on Android.
Scheduled delivery may vary depending on Android
background execution restrictions.


## Installation and Setup

### Prerequisites

- Flutter SDK 3.35.2
- Dart SDK
- Android Studio or Visual Studio Code
- Android emulator or physical Android device
- Git
- Firebase project configuration

### Clone the Repository

```bash
git clone https://github.com/m7-haque-rezwanul/daily-wellness-chceker.git
```

### Navigate to the Project

```bash
cd daily-wellness-chceker
```

### Install Dependencies

```bash
flutter pub get
```

### Check Available Devices

```bash
flutter devices
```

### Run the Application

```bash
flutter run
```

Select an Android device to test the complete
notification functionality.

Firebase must be correctly configured before using
registration and login functionality.


## Testing and Validation

The following functional test cases are used to evaluate
the application.

| Test Case | Expected Result |
|---|---|
| Valid registration | New user account created |
| Invalid registration | Validation error displayed |
| Valid login | User redirected to dashboard |
| Invalid login | Authentication error displayed |
| Habit completion | Progress indicator updated |
| Add favourite | Habit added to favourites |
| Restart application | Saved preferences restored |
| API request | Weather information displayed |
| API failure | Error and retry option displayed |
| Dark mode | Application theme updated |
| Schedule notification | Daily reminder registered |
| Test notification | Android notification displayed |
| Cancel notification | Scheduled reminder removed |
| Logout | User redirected to login screen |


## Development Challenges and Solutions

### Firebase and Android Compatibility

Dependency compatibility issues occurred during Android
application development. These were addressed by using
compatible Firebase package versions.

### Local Data Persistence

Habit completion and favourite selections needed to
remain available after restarting the application.

SharedPreferences was integrated to save and restore
application data during initialisation.

### External API Integration

Asynchronous API requests required loading states,
JSON parsing and error handling to provide a reliable
user experience.

### Android Notification Configuration

Notification implementation required Android permissions,
Gradle configuration and notification receivers.

Android manifest resource-linking errors were resolved
by placing notification receivers inside the application
element.

These challenges improved my understanding of debugging,
dependency management and Android application development.


## Future Improvements

- Cloud-based habit synchronisation using Firebase Firestore.
- Weekly and monthly wellness progress analytics.
- Custom user-created wellness habits.
- Location-based weather recommendations.
- Multiple configurable daily reminders.
- Improved accessibility and responsive layouts.
- iOS notification support.
- Automated unit, widget and integration testing.
- Google Play Store deployment.


## Developer Information

**Mohammad Rezwanul Haque**

Flutter Developer | Cyber Security and Digital Forensics Graduate

University of the West of England (UWE Bristol)

- [GitHub](https://github.com/m7-haque-rezwanul)
- [LinkedIn](https://www.linkedin.com/in/mohammad-rezwanul-haque-478668295)

## Acknowledgements

- Flutter and Dart documentation
- Firebase documentation
- Open-Meteo API
- Flutter Local Notifications documentation
- Material Design guidelines



