# Shamiri Hub

Shamiri Hub is a cross-platform Flutter application developed for the Shamiri Institute to streamline the management of intervention programs, sessions, schools, and fellows. Designed for both desktop and mobile, the app provides a responsive, intuitive dashboard that empowers supervisors, fellows, and administrators to efficiently coordinate and monitor activities.

## Features

- **Interactive Dashboard:** View real-time statistics, upcoming sessions, and key performance indicators at a glance
- **Calendar Scheduling:** Manage and view events, sessions, and group activities with an interactive calendar. Clickable days display detailed event lists
- **Schools Management:** Search, filter, and paginate through schools with a clean, professional table interface
- **Fellow Portal:** Track fellows' attendance, MPESA payout details, and session history with expandable rows and action menus
- **Access Control:** Placeholder authentication and access-denied screens for authorized access
- **Bug Reporting:** Integrated Sentry-powered bug report modal for submitting issues with screenshots
- **Responsive Design:** Optimized layouts for both mobile and desktop devices
- **Professional UI:** Clean, enterprise-grade styling with consistent design patterns

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code
- Android SDK (for Android development)
- Xcode (for iOS development on macOS)

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/ogemboeugene/shamiri_app.git
   cd shamiri_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

### Building for Production

#### Android
```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

#### Web
```bash
flutter build web --release
```

## Project Structure

```
lib/
├── main.dart              # Main application entry point and UI
assets/
├── images/
│   ├── shamiri.png       # App logo
│   └── sentry.svg        # Sentry branding for bug reports
android/                   # Android-specific configuration
ios/                      # iOS-specific configuration
```

## Dependencies

- `flutter_svg`: SVG rendering support
- `font_awesome_flutter`: Icon library
- `url_launcher`: External URL handling

## Configuration

### App Name and Branding
- Android: Update `android/app/src/main/AndroidManifest.xml`
- iOS: Update `ios/Runner/Info.plist`

### Assets
- App logo: `assets/images/shamiri.png`
- Bug report branding: `assets/images/sentry.svg`

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-feature`)
3. Commit your changes (`git commit -am 'Add new feature'`)
4. Push to the branch (`git push origin feature/new-feature`)
5. Create a Pull Request

## License

This project is developed for the Shamiri Institute.

## Support

For issues and feature requests, please use the in-app bug reporting feature or contact the development team.
