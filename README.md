# e-Hinga Mobile App

A Flutter mobile application for the e-Hinga Marketplace platform - an agricultural marketplace connecting producers, buyers, and traders in Rwanda.

## Features

- **Dashboard**: Real-time analytics with revenue trends, value chain distribution, and THRIVE 2030 metrics
- **Marketplace**: Browse and purchase agricultural products from local producers
- **Shopping Cart**: Add products to cart and manage quantities
- **Checkout**: Complete orders with mobile money payment (MTN Mobile Money & Airtel Money)
- **AI Chatbot**: Smart assistant for market intelligence and support

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- An IDE (VS Code or Android Studio recommended)

### Installation

1. **Navigate to the project directory**

   ```bash
   cd ehinga_mobile
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Project Structure

```
lib/
├── models/          # Data models (Product, CartItem, Order, User)
├── screens/         # App screens (Dashboard, Marketplace, Chatbot, Checkout)
├── services/        # Business logic services (Product, Cart, Chatbot)
└── main.dart       # App entry point
```

## Tech Stack

- **Framework**: Flutter
- **State Management**: Provider
- **Charts**: fl_chart
- **HTTP**: http package
- **Local Storage**: shared_preferences
- **Date Formatting**: intl

## Features Overview

### Dashboard Screen

- Displays key metrics: Active Groups, Producers, Listings, Revenue
- Revenue growth trend chart
- Value chain distribution pie chart
- THRIVE 2030 impact metrics

### Marketplace Screen

- Product browsing with categories
- Search functionality
- Add to cart
- Product details

### Chatbot Screen

- AI-powered assistant
- Market intelligence queries
- Real-time chat interface

### Checkout Screen

- Delivery details form
- Payment method selection (MTN Mobile Money / Airtel Money)
- Order summary
- Payment processing

## API Integration

The app integrates with:

- **Chatbot API**: `https://ehinga-chatbot-api-k5qcd3bmma-uc.a.run.app`
- **Marketplace API**: (To be configured based on backend)

## Building for Production

### Android

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

## Development Notes

- The app uses a dark theme matching the web version
- Cart data is persisted locally using shared_preferences
- Product data is currently using mock data (can be replaced with API calls)

## License

This project is part of the e-Hinga Marketplace platform for World Vision Rwanda.
