# Campus Circle

A comprehensive Flutter application designed to enhance campus life by connecting students, faculty, and staff through a unified digital platform.

## 🎯 Project Vision

Campus Circle aims to streamline campus communication, event management, academic resources, and social networking within educational institutions. Our goal is to create a vibrant digital ecosystem that enhances the campus experience for everyone.

## ✨ Key Features

- **Campus Directory**: Find students, faculty, and staff with detailed profiles
- **Event Management**: Discover, create, and manage campus events
- **Academic Resources**: Share notes, form study groups, and access course materials
- **Campus Services**: Access dining menus, transportation, and facility information
- **Social Networking**: Connect with the campus community through feeds and messaging
- **Real-time Notifications**: Stay updated with important campus announcements

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator (for iOS development)
- Android Emulator or physical device

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/sithushidesilva/campus_circle.git
   cd campus_circle
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   # For development
   flutter run
   
   # For web
   flutter run -d chrome
   
   # For specific device
   flutter devices  # List available devices
   flutter run -d [device-id]
   ```

### Development Commands

```bash
# Run tests
flutter test

# Code analysis
flutter analyze

# Build for release
flutter build apk          # Android
flutter build ios          # iOS
flutter build web          # Web
```

## 📋 Project Plan

See [PROJECT_PLAN.md](./PROJECT_PLAN.md) for detailed project roadmap, features, and development phases.

## 🏗️ Architecture

- **Frontend**: Flutter with Material Design 3
- **State Management**: Provider/Riverpod
- **Navigation**: GoRouter for declarative routing
- **Local Storage**: SharedPreferences + SQLite/Hive
- **Mock Data**: JSON files and in-memory data structures
- **UI Testing**: Flutter widget and integration tests

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📱 Platform Support

- ✅ **iOS** - Primary support
- ✅ **Android** - Primary support  
- ✅ **Web** - Secondary support
- 🔄 **Desktop** - Future support (Windows, macOS, Linux)

## 📞 Support

For questions and support:
- Create an issue in this repository
- Contact the development team
- Check the [project documentation](./docs/)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Campus Circle** - Connecting Campus Communities 🎓
