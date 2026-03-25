# emart_stucture

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Project Structure
lib/
│
├── core/
│   ├── config/
│   │    └── env.dart
│   │
│   ├── network/
│   │    ├── api_client.dart
│   │    ├── api_response.dart
│   │    ├── error_interceptor.dart
│   │    ├── token_interceptor.dart
│   │    └── refresh_interceptor.dart
│   │
│   ├── storage/
│   │    └── local_storage.dart
│   │
│   ├── utils/
│   │    └── pagination.dart
│   │
│   └── errors/
│        └── api_error.dart
│
├── features/
│   └── auth/
│        ├── models/
│        │    └── user_model.dart
│        │
│        ├── services/
│        │    └── auth_service.dart
│        │
│        ├── viewmodels/
│        │    └── auth_viewmodel.dart
│        │
│        └── views/
│             └── login_page.dart
│
├── app.dart
└── main.dart

