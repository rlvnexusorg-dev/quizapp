# Quiz App Blueprint

## Overview

A simple quiz application built with Flutter and Firebase. The app includes user authentication (login and sign up), a splash screen, a home screen, and a quiz screen.

## Features

* **User Authentication:** Users can create an account and log in using Firebase Authentication.
* **Splash Screen:** A simple splash screen is displayed when the app starts.
* **Home Screen:** After logging in, users are taken to a home screen where they can start a quiz.
* **Quiz Screen:** A multiple-choice quiz with a few sample questions.
* **Score Tracking:** The app keeps track of the user's score and displays it at the end of the quiz.

## Project Structure

```
lib
├── auth
│   ├── login_screen.dart
│   └── signup_screen.dart
├── screens
│   ├── home_screen.dart
│   ├── quiz_screen.dart
│   └── splash_screen.dart
└── main.dart
```

## Current Plan

* Modify `lib/main.dart` to initialize Firebase and launch the splash screen.
* Create `firebase_options.dart` for Firebase configuration.
