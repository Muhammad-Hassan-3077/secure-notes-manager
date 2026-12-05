# 🔐 Secure Notes Manager

A Flutter-based utility application developed as part of **Task 2 – Cross-Platform Utility Application with Encrypted Local Storage** during my App Development Internship at **Progree**.

Secure Notes Manager allows users to create, view, edit, search, and delete personal notes while storing their data locally using an encrypted Hive database.

## 📱 Project Overview

Secure Notes Manager is designed to provide a simple and user-friendly environment for managing personal notes. The application demonstrates CRUD operations, responsive user interfaces, local database integration, and encryption-based data protection.

## ✨ Features

- **Create Notes:** Add notes with a title and content.
- **Read Notes:** View saved notes on the home screen.
- **Update Notes:** Edit existing notes.
- **Delete Notes:** Remove notes with a confirmation dialog.
- **Search Notes:** Find notes by title or content.
- **Input Validation:** Prevent saving notes with empty titles or content.
- **Local Data Storage:** Store notes locally using Hive.
- **Encrypted Storage:** Protect Hive database contents using AES encryption.
- **Secure Key Storage:** Store and reuse the encryption key through Flutter Secure Storage.
- **Responsive UI:** Material Design interface with responsive layouts.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application framework |
| Dart | Programming language |
| Hive | Local NoSQL database |
| Hive AES Cipher | Local database encryption |
| Flutter Secure Storage | Secure encryption-key storage |
| Provider | State management |
| UUID | Unique note identification |
| Material Design 3 | User interface design |
| Android Studio | Development environment |

## 🏗️ Project Architecture

The project follows a feature-based structure with separate data, domain, and presentation layers.

```text
lib/
│
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
│
├── features/
│   └── notes/
│       ├── data/
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       │
│       ├── domain/
│       │   ├── entities/
│       │   └── repositories/
│       │
│       └── presentation/
│           ├── providers/
│           ├── screens/
│           └── widgets/
│
├── services/
│   ├── database/
│   └── security/
│
└── main.dart
```

## 🔒 Security Implementation

The application uses Hive encryption to protect locally stored note data.

### Encryption workflow

1. Generate a cryptographically secure 256-bit encryption key when one does not already exist.
2. Encode the key using Base64 URL encoding.
3. Store the key using Flutter Secure Storage.
4. Retrieve the existing key when the application starts.
5. Open the Hive database using `HiveAesCipher` and the retrieved key.

The Android manifest also disables automatic application backup to reduce the risk of restoring encrypted database data without its corresponding key.

**Important:** The encryption implementation is configured in the source code. Android physical-device encryption verification is a remaining testing step.

## 🚀 Getting Started

### Prerequisites

Install the following:

- Flutter SDK
- Dart SDK
- Android Studio
- Flutter and Dart plugins for Android Studio

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/Muhammad-Hassan-3077/secure-notes-manager.git
```

**2. Open the project directory**

```bash
cd secure_notes_manager
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

### Build APK

To generate a debug APK:

```bash
flutter build apk --debug
```

To generate a release APK:

```bash
flutter build apk --release
```

The generated APK files are located in:

```text
build/app/outputs/flutter-apk/
```

## 📸 Application Screenshots

Add your actual application screenshots to the `screenshots/` directory.

### Home Screen

![Secure Notes Home Screen](screenshots/home_screen.png)

### Create Note Screen

![Create Note Screen](screenshots/create_note.png)

### Edit and Delete

![Edit and Delete Notes](screenshots/edit_delete.png)

### Input Validation

![Input Validation](screenshots/validation.png)

## 🧪 Testing Status

| Test | Status |
|---|---|
| Flutter static analysis | Passed |
| Responsive UI visual check in Edge | Passed |
| Create note | Tested in Edge |
| Read note | Tested in Edge |
| Update note | Tested in Edge |
| Delete note | Tested in Edge |
| Empty-field validation | Tested in Edge |
| Debug APK generation | Successful |
| Release APK generation | Successful |
| Android physical-device testing | Pending |
| Android encryption verification | Pending |

## 🎯 Internship Task Objective

This project addresses the requirements of Progree Internship Task 2:

- Develop a cross-platform or native application.
- Implement responsive user interfaces.
- Capture user data through input fields.
- Perform Create, Read, Update, and Delete operations.
- Store data locally using a secure mobile database system.

## 👨‍💻 Developer

**Muhammad Hassan**

App Development Intern – Progree

BS Software Engineering

## 🏢 Internship

**Organization:** Progree  
**Task:** Task 2 – Cross-Platform Utility Application with Encrypted Local Storage  
**Framework:** Flutter  
**Project:** Secure Notes Manager

---

*Developed as part of the Progree App Development Internship.*