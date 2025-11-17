# Firebase Flutter Tutorial

A comprehensive Flutter application demonstrating Firebase integration with authentication, Firestore database operations, and cloud storage.

## Features

- **User Authentication**: Email/password login and logout functionality
- **Employee Management**: Create, view, and manage employee records
- **Firestore Database**: CRUD operations for employee data
- **Firebase Storage**: File upload and management capabilities
- **Real-time Data**: Live updates from Firestore

## Project Structure

```
lib/
├── Controllers/
│   ├── AddData.dart      # Employee creation form
│   └── AllData.dart      # Employee list display
├── auth/
│   └── login.dart        # Authentication screen
├── model/
│   └── Employee.dart     # Employee data model
├── firebase_options.dart # Firebase configuration
├── firestore.dart        # Firestore service wrapper
├── firestore_storage.dart # Firebase Storage service
├── main.dart             # App entry point
└── page1.dart            # Home screen after login
```

## Firebase Configuration

### Project Details
- **Project ID**: `fir-activity-a4444`
- **Storage Bucket**: `fir-activity-a4444.firebasestorage.app`

### Firebase Services Used
1. **Firebase Authentication** (`firebase_auth`)
2. **Cloud Firestore** (`cloud_firestore`)
3. **Firebase Storage** (`firebase_storage`)
4. **Firebase Core** (`firebase_core`)

### Database Schema

#### Employees Collection
```javascript
employees/ (collection)
  ├── {documentId}/ (document)
  │   ├── name: string
  │   ├── email: string
  │   └── password: string
```

### Firebase Security Rules

#### Firestore Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

#### Storage Rules
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Installation & Setup

### Prerequisites
- Flutter SDK (>= 3.10.0)
- Firebase account
- Android Studio / VS Code

### Step 1: Clone and Install Dependencies
```bash
git clone <repository-url>
cd firebase
flutter pub get
```

### Step 2: Firebase Project Setup
1. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Authentication (Email/Password)
3. Create Firestore Database
4. Set up Firebase Storage

### Step 3: Platform Configuration

#### Android
1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/google-services.json`
3. Add Google Services plugin to `android/build.gradle`

#### iOS
1. Download `GoogleService-Info.plist` from Firebase Console
2. Place it in `ios/Runner/GoogleService-Info.plist`

### Step 4: Update Firebase Configuration
Replace the configuration in `lib/firebase_options.dart` with your project's details:
- Update `apiKey`, `appId`, `messagingSenderId`, `projectId`
- Update `storageBucket` to match your project

## Usage Guide

### 1. Authentication
- **Login**: Use email and password to authenticate
- **Logout**: Sign out from the home screen

### 2. Employee Management

#### Add Employee
1. Navigate to `/add_employee` route
2. Fill in employee details:
   - Name (required)
   - Email (required)
   - Password (required)
3. Click "Save" to store in Firestore

#### View All Employees
1. Navigate to `/all_data` route
2. View real-time list of all employees
3. Data automatically updates when changes occur

### 3. File Storage
The app includes Firebase Storage service for:
- Image uploads (`images/` directory)
- Video uploads (`videos/` directory)
- Generic file uploads
- File metadata management

## API Reference

### FirestoreService
```dart
// Add document
await FirestoreService.addDocument('employees', employeeData);

// Get documents
QuerySnapshot snapshot = await FirestoreService.getDocuments('employees');

// Stream documents
Stream<QuerySnapshot> stream = FirestoreService.streamDocuments('employees');

// Update document
await FirestoreService.updateDocument('employees/{id}', updatedData);

// Delete document
await FirestoreService.deleteDocument('employees/{id}');
```

### FirebaseStorageService
```dart
// Upload file
String url = await FirebaseStorageService.uploadFile(file, 'path/to/file');

// Upload image
String imageUrl = await FirebaseStorageService.uploadImage(imageFile);

// Get download URL
String url = await FirebaseStorageService.getDownloadURL('path/to/file');

// Delete file
await FirebaseStorageService.deleteFile('path/to/file');
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^3.6.0
  firebase_auth: ^5.3.1
  cloud_firestore: ^5.4.4
  firebase_storage: ^12.3.2
  path: ^1.9.0
  cupertino_icons: ^1.0.8
```

## Running the App

```bash
# Run in debug mode
flutter run

# Run for specific platform
flutter run -d android
flutter run -d ios
flutter run -d web
```

## Troubleshooting

### Common Issues

1. **Firebase Initialization Error**
   - Ensure `google-services.json` (Android) or `GoogleService-Info.plist` (iOS) is properly configured
   - Check Firebase project settings and bundle/package names

2. **Authentication Issues**
   - Enable Email/Password authentication in Firebase Console
   - Check Firebase Security Rules

3. **Firestore Permission Denied**
   - Verify Firestore security rules allow authenticated users
   - Ensure user is logged in before accessing data

4. **Storage Issues**
   - Check Firebase Storage security rules
   - Verify storage bucket configuration

## Development Notes

### Data Models
- `Employee` class represents the employee data structure
- Includes automatic Firestore serialization/deserialization

### Error Handling
- Comprehensive error handling throughout the app
- User-friendly error messages displayed in UI
- Proper loading states during async operations

### State Management
- Uses StatefulWidget with setState for local state
- Stream-based real-time updates from Firestore

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is for educational purposes. Feel free to use and modify as needed.
