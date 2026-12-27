# FocusTimer
[![Download APK](https://img.shields.io/badge/Download-Android%20APK-3F51B5?style=for-the-badge&logo=android&logoColor=white)](https://github.com/medali-bay/Flutter_project/releases/latest/download/Timer.apk)
## Project Overview

FocusTimer is a mobile application developed using Flutter
and based on the Pomodoro technique. It helps students manage
their study time through alternating focus sessions and breaks.

## Students

- Name: BAYA CHATTI Mohamed ali / FRADI farah
- Class: BI 3
- Subject: Subject 9 - FocusTimer

## Features

- Circular animated countdown
- Start, pause and reset controls
- Automatic switching between focus sessions and breaks
- Short and long breaks
- Customizable session durations
- Session history
- Daily focus time statistics
- Local data storage
- Light and dark modes

## Technologies

- Flutter
- Dart
- Material Design 3
- setState() for state management
- SharedPreferences for local storage

## Packages Used

- material_ui
- shared_preferences
- cupertino_icons

## Project Structure

lib/
├── main.dart
├── models/
│   └── session.dart
├── services/
│   └── storage_service.dart
└── screens/
    ├── timer_screen.dart
    ├── history_screen.dart
    └── settings_screen.dart

## How to Run

1. Install Flutter SDK.
2. Clone the repository.

    git clone https://github.com/medali-bay/Flutter_project.git

3. Navigate to the project.

    cd Flutter_project

4. Install dependencies.

    flutter pub get

5. Run the application.

    flutter run

## Build APK

    flutter build apk --release

## Screenshots


| [Timer](screenshots/timer.png) | [History](screenshots/history.png) | [Settings](screenshots/settings.png) |

