# Flutter Production Starter

A production-ready Flutter starter template.

## Features
- **State Management**: Riverpod + Code Generation
- **Routing**: GoRouter
- **Code Generation**: Freezed, JSON Serializable
- **Backend**: Firebase (Core, Auth, Firestore)
- **Linting**: Flutter Lints

## Setup

1.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

2.  **Run Code Generation**:
    ```bash
    dart run build_runner build -d
    ```

3.  **Configure Firebase**:
    
    *Prerequisite: Install the Firebase CLI (`npm install -g firebase-tools`) and log in (`firebase login`).*

    Run the configuration command and follow the prompts:
    ```bash
    flutterfire configure
    ```
    This generates `lib/firebase_options.dart`.

    **Important**: Open `lib/bootstrap.dart` and uncomment the following:
    - Imports: `package:firebase_core/firebase_core.dart` and `firebase_options.dart`
    - Initialization: `await Firebase.initializeApp(...)`

## Customization

### Launcher Icons
1.  Add your icon image to `assets/icon/icon.png`.
2.  Run the generator:
    ```bash
    dart run flutter_launcher_icons
    ```

### Splash Screen
1.  Add your splash image to `assets/splash/splash.png`.
2.  Run the generator:
    ```bash
    dart run flutter_native_splash:create
    ```

## Usage
Start a new feature in `lib/features/`.
