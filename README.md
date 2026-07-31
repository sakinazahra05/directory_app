# User Directory App

A Flutter User Directory application built using **Flutter, Riverpod, Dio, and ReqRes API**.

The app fetches users from the API and displays their profile picture, name, and email. Users can tap on a user to view detailed information. The app also supports pagination, pull-to-refresh, loading states, error handling, and empty states.

## Features

### User List

* Fetch users from ReqRes API
* Display users in a scrollable list
* Show:

    * Profile Picture
    * First Name
    * Last Name
    * Email Address

### User Details

* Tap any user to open the details screen
* Display:

    * User ID
    * First Name
    * Last Name
    * Email
    * Profile Image

### Pagination

* Load users page by page
* Automatically load the next page when reaching the bottom
* Show a loading indicator while loading more users
* Display **"All users loaded"** when there are no more pages

### Pull to Refresh

* Pull down on the user list to refresh the data
* Reloads users from page 1

### Loading & Error States

* Loading indicator while fetching users
* Error message if the API request fails
* Retry button when loading fails
* Empty state when no users are available

## Technologies Used

* **Flutter** — UI development
* **Dart** — Programming language
* **Riverpod** — State management
* **Dio** — HTTP/API requests
* **flutter_dotenv** — Environment variable management
* **ReqRes API** — User data API

## API Endpoints

### Get Users

```text
GET https://reqres.in/api/users?page=1
```

The `page` parameter is changed to load different pages.

Example:

```text
GET https://reqres.in/api/users?page=2
```

### Get Single User

```text
GET https://reqres.in/api/users/2
```

## Project Setup

### 1. Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### 2. Open the Project

Open the project in **Android Studio** or **VS Code**.

### 3. Install Dependencies

Run:

```bash
flutter pub get
```

### 4. Create the `.env` File

Create a `.env` file in the root directory of the project:

```text
REQRES_API_KEY=YOUR_REQRES_API_KEY
```

Replace `YOUR_REQRES_API_KEY` with your own ReqRes API key.

**Important:** The `.env` file contains a private API key and must not be uploaded to GitHub.

The `.env` file is included in `.gitignore`.

### 5. Run the Application

Connect an Android device or start an emulator and run:

```bash
flutter run
```

## Folder Structure

```text
lib/
│
├── main.dart
│
├── services/
│   └── api_service.dart
│
└── features/
    └── users/
        │
        ├── models/
        │   └── user_model.dart
        │
        ├── providers/
        │   └── user_provider.dart
        │
        ├── repository/
        │   └── user_repository.dart
        │
        ├── screens/
        │   ├── user_screen.dart
        │   └── user_detail_screen.dart
        │
        └── widgets/
            └── user_card.dart
```

## Folder Explanation

### `models/`

Contains the `UserModel` class used to represent user data received from the API.

### `providers/`

Contains Riverpod state management logic, including:

* User list state
* Loading state
* Error state
* Pagination state
* Refresh functionality

### `repository/`

Handles communication between the provider and API service and converts API responses into user models.

### `services/`

Contains the Dio API service responsible for making HTTP requests to ReqRes.

### `screens/`

Contains the application screens:

* User List Screen
* User Details Screen

### `widgets/`

Contains reusable UI components such as the user card.

## Packages Used

### flutter_riverpod

Used for state management and managing the user list, loading states, errors, and pagination.

### dio

Used to make HTTP GET requests to the ReqRes API.

### flutter_dotenv

Used to load the ReqRes API key from the `.env` file without directly placing the key in the source code.

## Pagination Flow

The application initially requests:

```text
Page 1
```

The API returns information such as:

```text
page: 1
total: 12
total_pages: 2
```

When the user reaches the bottom of the list, the application requests:

```text
Page 2
```

The users from page 2 are added to the existing list.

When all pages have been loaded, the application displays:

```text
All users loaded
```

## Pull-to-Refresh Flow

Users can pull down on the list to refresh the data.

The application:

1. Clears the current list
2. Requests page 1 again
3. Updates the user list
4. Resets pagination

## Error Handling

If the API request fails, the application displays an error message and provides a **Retry** button.

Example:

```text
Failed to load users. Please try again.
```

## Build Release APK

To create a release APK, run:

```bash
flutter build apk --release
```

The generated APK can be found at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Requirements

Before running the project, make sure you have:

* Flutter SDK installed
* Dart SDK
* Android Studio or VS Code
* Android emulator or physical Android device
* ReqRes API key

## Author

**Sakina Zahra**

Flutter Developer
