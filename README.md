# Flipkart Flutter Project

## Project Overview
This project is a Flutter-based mobile application designed as a clone of the Flipkart e-commerce platform. It focuses on replicating the UI/UX of the original app, including the multi-tabbed home screen, navigation, and authentication flows.

## Key Features
- **Multi-Tabbed Home Screen**: Includes sections for "For You", "Fashion", "Mobiles", "Beauty", "Electronics", and "Home".
- **Dynamic Banners**: Interactive image sliders for promotions and deals.
- **Category-Wise Discovery**: Dedicated UI sections for different product categories with deal boxes and spotlight brands.
- **Authentication UI**: Complete login flow screens for both Email and Phone-based authentication.
- **Bottom Navigation**: Custom-designed bottom navigation bar to switch between core application modules.
- **Responsive Components**: Reusable widgets for text, spacing, and complex deal layouts.

## Application Modules

### Authentication Module
- Purpose: Handles user entry and identification.
- Main functionality: Email login and Phone number login screens.
- Current status: **UI Only**.

### Home Module
- Purpose: The main landing area for product discovery.
- Main functionality: Displays banners, deal boxes, spotlight brands, and category-specific sections (Fashion, Beauty, etc.).
- Current status: **Partially Implemented (UI complete with static data)**.

### Dashboard Module
- Purpose: Manages the core navigation of the app.
- Main functionality: Provides a wrapper with a Bottom Navigation Bar to switch between Home, Play, Categories, Account, and Cart.
- Current status: **Implemented**.

### Cart, Account, Play, and Categories Modules
- Purpose: Secondary core features of the e-commerce experience.
- Current status: **Pending (Placeholder screens)**.

## User Flow
1. User opens the application and lands on the **Dashboard (Home Page)**.
2. User can browse various deals and categories on the **Home Screen**.
3. User can switch between different category tabs (e.g., Fashion, Beauty) within the Home module.
4. User can navigate to **Play**, **Categories**, **Account**, or **Cart** using the bottom navigation bar.
5. User can access the **Login** screens from the authentication module.

## Technology Stack

| Technology | Usage |
|---|---|
| Flutter | Mobile application framework |
| Dart | Programming language |
| Google Fonts | Custom typography (Inter, etc.) |
| Carousel Slider | Image banners and sliders |
| Flutter Bounce | Interactive button animations |

## Architecture
The project follows a simple and clean folder-based organization:
- **UI Layer**: Managed within the `lib/screens` and `lib/widgets` directories.
- **Utilities**: Centralized constants for colors, icons, and spacing in `lib/utils`.

## Project Structure
```text
lib/
├── screens/         # All application screens (Auth, Dashboard, Home, etc.)
│   ├── auth/        # Login and registration screens
│   └── dashboard/   # Main app wrapper and its sub-pages (Home, Cart, etc.)
├── widgets/         # Reusable UI components (TextWidget, etc.)
├── utils/           # Constants for colors, icons, spacing, and screen size
└── main.dart        # Application entry point
```

## State Management
- **setState**: Currently used for local widget state management (e.g., switching tabs, handling popups).
- **Status**: No global state management (like GetX or Bloc) is implemented yet.

## UI / UX
- **Theme**: Custom color palette defined in `ColorUtils` to match Flipkart's branding.
- **Typography**: Uses `GoogleFonts` for a professional look.
- **Gradients**: Custom linear gradients for app bars and special deal sections.
- **Components**: Reusable `TextWidget` for consistent typography and `Spacing` utilities for layout management.

## Installation & Setup
1. Clone the project to your local machine.
2. Ensure you have the Flutter SDK installed.
3. Open the project in Android Studio or VS Code.
4. Run `flutter pub get` in the terminal to fetch dependencies.
5. Connect an Android/iOS emulator or physical device.
6. Run the project using `flutter run`.

## Current Development Status

### Completed
- **Dashboard Navigation**: Core bottom navigation structure.
- **Home UI**: Extensive UI for For You, Fashion, and Beauty sections.
- **Auth UI**: Email and Phone login screen layouts.
- **Utility Classes**: Centralized management for colors, icons, and sizing.

### Partially Implemented
- **Home Components**: Banners and deal boxes are functional with static data but lack backend integration.

### Pending
- **Functional Modules**: Cart, Play, Categories, and Account pages (currently placeholders).
- **Backend Integration**: API services and data models.
- **Authentication Logic**: Firebase or custom backend auth integration.

## Known Issues
- **Static Data**: All product information, images, and deals are currently hardcoded or using network image placeholders.
- **Empty Pages**: Several core tabs (Cart, Account, etc.) show a placeholder widget.

## Author
**Developed by:** Sagar Kumar  
**Role:** Flutter Developer
