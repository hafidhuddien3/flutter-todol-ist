## How to install

```js
flutter pub get
```

## How to run the project

```js
flutter run
```

## Technologies used

Flutter SDK

Dart programming language

Material Design widgets (default UI toolkit)

Optional packages from pub.dev (e.g. http, shared_preferences)

## Folder structure

```js
lib -> http -> api
    -> assets
    -> widget
    -> screen
    -> services
    -> storage
    -> type
```

## Brief explanation of the architecture

http/api  
Contains API clients and request/response handling. For example, TodoStorageAPIService that fetches todos from a backend. Keeps networking code isolated.

assets  
Holds static files like images, icons, fonts, and configuration JSON. Declared in pubspec.yaml under assets:.

widget  
Small, reusable UI components (custom buttons, form fields, cards). Promotes DRY code and consistency across screens.

screen  
Full pages or views in your app (e.g., TodoListScreen, TodoFormScreen). Each screen composes widgets and connects to services.

services  
Business logic layer. Example: TodoStorageService (local) and TodoStorageAPIService (remote). They implement a common interface (ITodoService) so screens don’t care which backend is active.

storage  
Handles persistence: SharedPreferences, Hive, SQLite. Keeps local storage concerns separate from services.

type  
Data models and type definitions. Example: Todo class with fromJson/toJson. Ensures consistent data structures across API, storage, and UI.