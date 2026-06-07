# 📈 Stock Trading App

A modern Stock Trading application built with Flutter that allows users to explore stocks, invest,
manage favorites, track transactions, and view stock predictions using Clean Architecture and Cubit
State Management.

---

## 🚀 Features

### 🔐 Authentication

- Login with Email & Password
- Register New Account
- Forgot Password using OTP Verification
- Reset Password

### 📊 Stocks

- Browse Available Stocks
- View Stock Details
- Search Stocks
- Filter Stocks
- View Stock Predictions

### 💰 Investment

- Buy Stocks
- Sell Stocks
- View Investment Portfolio
- Track Investment Performance

### ❤️ Favorites

- Add Stocks to Favorites
- Remove Stocks from Favorites
- View Favorite Stocks

### 📜 Transaction History

- View Buy/Sell History
- Track Investment Activities

### 👤 Profile

- View User Information
- Edit Profile
- Logout

---

## 🏗️ Architecture

This project follows **Clean Architecture** principles.

```
lib
├── core
│   ├── common
│   ├── network
│   ├── services
│   └── utils
│
├── features
│   ├── auth
│   ├── home
│   ├── stocks
│   ├── favorites
│   ├── investment
│   ├── history
│   └── profile
│
└── main.dart
```

### Layers

#### Presentation Layer

- Screens
- Widgets
- Cubits
- States

#### Domain Layer

- Entities
- Repositories
- Use Cases

#### Data Layer

- Models
- Data Sources
- Repository Implementations

---

## 🛠️ Tech Stack

### State Management

- Flutter Bloc / Cubit

### Dependency Injection

- GetIt

### Networking

- Dio

### Local Storage

- SharedPreferences

### Architecture

- Clean Architecture

### Code Generation

- Json Serializable
- Build Runner

---

## 📦 Packages Used

```yaml
flutter_bloc:
dio:
get_it:
equatable:
shared_preferences:
json_annotation:
json_serializable:
build_runner:
```

---

## 📱 Screens

### Authentication

- Login Screen
- Register Screen
- Forgot Password Screen
- OTP Verification Screen
- Reset Password Screen

### Main Application

- Home Screen
- Stock Details Screen
- Favorites Screen
- Portfolio Screen
- History Screen
- Profile Screen

---

## ⚙️ Installation

### Clone Repository

```bash
git clone https://github.com/your-username/stock-trading-app.git
```

### Navigate to Project

```bash
cd stock-trading-app
```

### Install Dependencies

```bash
flutter pub get
```

### Run Application

```bash
flutter run
```

---

## 🧪 Testing

Run Unit Tests:

```bash
flutter test
```

Run Analyze:

```bash
flutter analyze
```

---

## 📸 Screenshots

| Login      | Home       | Details    |
|------------|------------|------------|
| Screenshot | Screenshot | Screenshot |

---

## 👨‍💻 Developed By

Mohamed Mousa

Mobile Application Developer | Flutter Developer

---

## 📄 License

This project is developed for educational and portfolio purposes.