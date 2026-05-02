# Gold Price Calculator

A Flutter application to calculate the price of gold based on its karat and weight.

## Screenshots

| Light Mode | Dark Mode |
| :---: | :---: |
| <img src="assets/screenshots/1.png" width="300" alt="Light Mode" /> | <img src="assets/screenshots/2.png" width="300" alt="Dark Mode" /> |

## Features

- **Real-time Price Fetching**: Fetch the latest gold price from a mock API.
- **Dynamic Calculation**: Calculate price based on selected karat (24K, 22K, 18K) and weight in grams.
- **Formula-based Logic**: `total = base_price * (karat/24) * weight`.
- **Theme Switching**: Toggle between Light and Dark mode directly in the app.
- **Language Switching**: Change app language between Indonesian and English via a dedicated dialog.
- **Fully Localized**: All strings and dates are localized for both supported languages.
- **Local Caching**: Stores the last fetched price using `shared_preferences` for offline access.
- **Input Validation**: Ensures weight is not empty or negative.
- **IDR Currency Formatting**: Standard Indonesian currency formatting using the `intl` package.

## Architecture

This project follows a **Simplified Standard Pattern** (Clean Architecture principles optimized for productivity):

1. **Core Layer (`lib/core/`)**:
   - Centralized configurations for Themes, Routes, and Localization.
   - Domain Entities (`GoldPrice`) and shared Utils (`CurrencyFormatter`).
2. **Data Layer (`lib/data/`)**:
   - Handles data retrieval from Remote (API) and Local (Caching) sources.
   - Repository implementation that manages data flow and fallbacks.
3. **Presentation Layer (`lib/presentation/`)**:
   - UI Screens (`GoldPricePage`) and reusable Widgets.
4. **State Management (`lib/providers/`)**:
   - Uses **Provider** for clean state management and repository dependency injection.

### Why Provider?

- **Efficiency**: Minimal boilerplate with high performance.
- **Consistency**: Centralized source of truth for UI state.
- **Testability**: Decouples logic from UI, enabling easy unit testing.

## Getting Started

### Prerequisites

- Flutter SDK (Latest Stable)
- Dart SDK

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/rizkyghofur/gold_price_calculator.git
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Generate localizations and mocks:

   ```bash
   flutter gen-l10n
   dart run build_runner build --delete-conflicting-outputs
   ```

4. Run the app:

   ```bash
   flutter run
   ```

## Running Tests

To run unit tests:

```bash
flutter test
```
