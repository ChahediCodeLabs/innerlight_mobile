# InnerLight - Daily Cognitive Gym

InnerLight is a mental tracking app designed as a "Daily Cognitive Gym" that helps users improve their cognitive abilities through daily training sessions.

## Features

### Core Mechanics
- **Daily Loop**: Users can complete only ONE session every 24 hours
- **Rest Mode**: App locked if < 20 hours since last session
- **Session Available**: App unlocked if > 20 hours since last session

### Cognitive Indices
Users track three key indices (0.0 - 100.0):
- **Personality Index**: Measures personality development
- **Intelligence Index**: Tracks cognitive intelligence
- **Concentration Index**: Monitors focus and attention

### Training Games
1. **N-Back Game** (Focus Training)
   - Shows sequence of icons changing every 2 seconds
   - User taps MATCH if current icon matches the one from 2 steps ago
   - Improves working memory and concentration

2. **Raven Logic Game** (Intelligence Training)
   - 2x2 grid puzzles with missing elements
   - Pattern recognition and logical reasoning
   - Progressive difficulty levels

## Tech Stack

- **Flutter**: Latest version for cross-platform mobile development
- **Firebase Firestore**: Backend database for user data and session history
- **Firebase Auth**: User authentication with email/password
- **Provider**: State management solution

## Project Structure

```
lib/
├── models/
│   └── user_profile.dart          # User data model with cognitive indices
├── services/
│   ├── auth_service.dart          # Firebase authentication
│   └── firestore_service.dart     # Firestore database operations
├── screens/
│   ├── auth_gate.dart             # Authentication routing
│   ├── dashboard_screen.dart      # Main dashboard with state machine
│   └── login_screen.dart          # Login/Signup interface
├── widgets/
│   └── games/
│       ├── n_back_game.dart       # N-Back concentration game
│       └── raven_logic_game.dart  # Raven logic puzzle game
└── main.dart                      # App entry point with Firebase setup
```

## Setup Instructions

### 1. Firebase Configuration
1. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Authentication (Email/Password) and Firestore Database
3. Download the configuration files for your platforms
4. Update `firebase_options.dart` with your Firebase project credentials

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the App
```bash
flutter run
```

## Data Model

### UserProfile
```dart
class UserProfile {
  final String uid;
  final String email;
  final String timezone;
  int currentStreak;
  DateTime lastActiveDate;
  double personalityIndex;
  double intelligenceIndex;
  double concentrationIndex;
  
  bool get isSessionAvailable => 
    DateTime.now().difference(lastActiveDate).inHours >= 20;
}
```

## State Machine Logic

The dashboard implements a simple state machine:

- **STATE A (Locked)**: Shows "Rest Mode" UI when `isSessionAvailable` is false
- **STATE B (Unlocked)**: Shows "Start Daily Session" button when `isSessionAvailable` is true

## Game Flow

1. User logs in and lands on the dashboard
2. If session is available, tap "Start Daily Session"
3. Select a training game from the modal
4. Complete the game session
5. Score is saved and indices are updated
6. App enters rest mode for 20 hours

## Design System

- **Primary Color**: #00E5FF (Cyan)
- **Background**: #121212 (Dark)
- **Theme**: Material Design Dark Theme
- **Typography**: Clean, minimal interface with high contrast

## Contributing

This is a demonstration project showcasing Flutter architecture with Firebase integration and cognitive science principles.

## License

MIT License - feel free to use this project for learning and development purposes.
