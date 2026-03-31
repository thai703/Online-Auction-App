# Online Auction App - Flutter Mobile Client

Welcome to the **Online Auction App**, the mobile front-end for our comprehensive auction platform. Built with **Flutter**, this application provides users with an intuitive and seamless experience for bidding, browsing products, managing their profiles, and interacting with real-time auctions.

## ✨ Key Features
- **User Authentication**: Secure Login and Registration integrated with JWT tokens.
- **Real-time Bidding**: Instantaneous bid synchronization utilizing WebSocket connections.
- **Auction Discovery**: Beautiful and responsive UI to discover active, upcoming, and past auctions.
- **Profile Management**: Track bidding history, review won items, and manage personal account details.
- **Cross-Platform**: Compiles natively for iOS and Android from a single codebase.

## 🛠️ Tech Stack
- **Framework**: [Flutter](https://flutter.dev/) & Dart
- **Networking**: REST API communication for standard CRUD operations.
- **Real-time Engine**: WebSockets for live bidding events and instant notifications.

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://flutter.dev/docs/get-started/install) installed (version 3.x+ recommended).
- Android Studio, VS Code, or Xcode configured for Flutter development.
- A running instance of the **Online Auction Backend API** (Spring Boot).

### Installation & Running
1. Clone the repository (if you haven't already):
   ```bash
   git clone https://github.com/thai703/Online-Auction-App.git
   ```
2. Navigate to the project directory and install the required dependencies:
   ```bash
   cd Online-Auction-App
   flutter pub get
   ```
3. Run the app on a connected device or emulator:
   ```bash
   flutter run
   ```

## ⚙️ Configuration
Before running the application in a production or specific test environment, ensure that the API base URLs and WebSocket endpoints in the source code point to your active Spring Boot backend server.
