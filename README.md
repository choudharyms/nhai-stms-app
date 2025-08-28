# NHAI Smart Toilets 🚻

A Flutter mobile application for monitoring and managing smart toilet facilities along National Highway Authority of India (NHAI) highways. This app provides real-time facility status, cleanliness monitoring, user feedback system, and staff management tools.

## 📱 Features

### For Users
- **Real-time Facility Monitoring**: View cleanliness scores and availability status
- **Smart Search**: Find the nearest clean toilet facilities
- **AI-powered Analysis**: Intelligent facility condition assessment
- **User Rating System**: Rate and review facilities
- **Issue Reporting**: Quick reporting of maintenance issues
- **Live Dashboard**: Overview of active facilities and statistics

### For Staff
- **Task Management Dashboard**: Prioritized cleaning and maintenance tasks
- **Real-time Notifications**: Instant alerts for urgent issues
- **Facility Status Updates**: Update maintenance and cleaning status
- **User Complaint Management**: Handle and resolve user reports

## 🏗️ Architecture

- **Frontend**: Flutter (Cross-platform mobile app)
- **Backend**: Node.js API (deployable on Vercel)
- **Database**: MongoDB/PostgreSQL (configurable)
- **Real-time Updates**: HTTP polling with WebSocket support
- **AI Analysis**: Smart scoring system for facility conditions

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/nhai_app.git
   cd nhai_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API endpoint**
   ```dart
   // In lib/main.dart, update the API URL
   String apiUrl = "https://your-api-url.vercel.app";
   ```

4. **Run the application**
   ```bash
   # For development
   flutter run

   # For web
   flutter run -d chrome

   # For specific device
   flutter devices
   flutter run -d [device-id]
   ```

## 🌐 Deployment

### Mobile App Deployment

#### Android (Google Play Store)
```bash
# Build release APK
flutter build apk --release

# Build App Bundle (recommended for Play Store)
flutter build appbundle --release
```

#### iOS (Apple App Store)
```bash
# Build for iOS
flutter build ios --release
```

### Web Deployment

#### Deploy to Firebase Hosting
```bash
# Build web version
flutter build web --release

# Deploy to Firebase
firebase login
firebase init hosting
firebase deploy
```

#### Deploy to Vercel
```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel --prod
```

#### Deploy to Netlify
```bash
# Build the app
flutter build web

# Deploy via Netlify CLI
netlify deploy --dir=build/web --prod
```

## 📁 Project Structure

```
nhai_app/
├── android/          # Android-specific files
├── ios/              # iOS-specific files
├── lib/              # Flutter source code
│   ├── main.dart     # Main application entry
│   ├── screens/      # UI screens
│   ├── widgets/      # Reusable widgets
│   ├── models/       # Data models
│   └── services/     # API and business logic
├── test/             # Unit and widget tests
├── web/              # Web-specific files
├── pubspec.yaml      # Flutter dependencies
└── README.md         # This file
```

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:

```env
API_BASE_URL=https://your-api-url.vercel.app
GOOGLE_MAPS_API_KEY=your_google_maps_key
FIREBASE_PROJECT_ID=your_firebase_project
```

### API Integration
The app connects to a backend API for real-time data. If the API is unavailable, it falls back to dummy data for demonstration purposes.

**Required API Endpoints:**
- `GET /api/facilities` - Get all toilet facilities
- `POST /api/facilities/{id}/rating` - Submit user rating
- `POST /api/facilities/{id}/report` - Report facility issues
- `GET /api/staff/tasks` - Get staff tasks (for staff dashboard)

## 🎨 Design System

### Colors
- **Primary Blue**: `#003366` (NHAI Brand Color)
- **Accent Orange**: `#FF6600` (Action buttons)
- **Success Green**: `#4CAF50` (Clean facilities)
- **Warning Orange**: `#FF9800` (Needs attention)
- **Error Red**: `#F44336` (Critical issues)

### Typography
- **Headings**: Bold, sizes 18-24px
- **Body**: Regular, size 14-16px
- **Captions**: Light, size 12px

## 📊 Features in Detail

### Smart Facility Monitoring
- Real-time cleanliness scoring (1-10 scale)
- Automatic status updates based on sensor data
- Visual indicators for facility conditions
- Usage analytics and trends

### AI-Powered Analysis
- Intelligent assessment of facility conditions
- Predictive maintenance recommendations
- Usage pattern analysis
- Automated priority assignment for cleaning tasks

### User Experience
- Intuitive search and filtering
- Location-based facility discovery
- Quick rating and feedback system
- Offline mode with cached data

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run integration tests
flutter drive --target=test_driver/app.dart
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines
- Follow Flutter/Dart style conventions
- Add tests for new features
- Update documentation for API changes
- Use meaningful commit messages

## 📝 API Documentation

### Facility Object Structure
```json
{
  "id": "NH1",
  "name": "Facility Name",
  "location": "Highway KM marker",
  "status": "active|maintenance|closed",
  "sensors": {
    "cleanlinessScore": 8,
    "usage": 245,
    "lastCleaned": "2024-01-15T10:30:00Z"
  },
  "userRating": "4.2",
  "coordinates": {
    "lat": 28.6139,
    "lng": 77.2090
  }
}
```

## 🔐 Security

- API communication over HTTPS
- User data encryption
- No sensitive information stored locally
- Regular security audits and updates

## 📱 Supported Platforms

- ✅ Android 5.0+ (API level 21+)
- ✅ iOS 11.0+
- ✅ Web (Chrome, Firefox, Safari, Edge)
- ✅ Windows, macOS, Linux (Desktop)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.



## 🗺️ Roadmap

### Version 2.0 (Planned)
- [ ] GPS Navigation to facilities
- [ ] Real-time occupancy tracking
- [ ] Multi-language support (Hindi, English, regional languages)
- [ ] Dark mode theme
- [ ] Push notifications for maintenance staff
- [ ] Offline map caching
- [ ] Payment integration for premium facilities

### Version 2.1 (Future)
- [ ] Voice commands and accessibility features
- [ ] AR wayfinding for facility location
- [ ] Integration with Google Maps/Apple Maps
- [ ] Social features (facility reviews, photos)
- [ ] Admin panel for facility management
- [ ] Advanced analytics dashboard

## 🙏 Acknowledgments

- National Highway Authority of India (NHAI)
- Flutter development community
- Contributors and beta testers
- Highway facility maintenance teams

---

**Made with ❤️ for cleaner and smarter highway facilities across India**

*Contributing to Digital India initiative through smart infrastructure monitoring*
