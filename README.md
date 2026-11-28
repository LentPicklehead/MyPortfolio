# ⚡ Phil Hope's Portfolio

A sleek, responsive, cyberpunk-inspired developer portfolio web application built with **Flutter for Web** and backed by **Google Firebase** (Authentication & Cloud Firestore). Designed to showcase my full-stack projects, career experiences, technical skills, and client recommendations with high aesthetic polish and smooth animations.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)

---

## ✨ Features

- **Terminal-Inspired Cyberpunk Aesthetic**: Modern dark mode canvas (`#0A0D14`) with glassmorphism navigation, neon status badges, interactive hover effects, and terminal command card styling.
- **Adaptive & Mobile Responsive**: Tailored layouts across Mobile, Tablet / iPad (768px portrait), and Desktop viewports, including an adaptive drawer menu and dynamic card heights.
- **Zero-Flicker Cold Load**: Custom embedded HTML/CSS splash screen in `web/index.html` with animated neon progress bars so visitors never see a blank white screen while the Flutter Web engine initializes.
- **Curriculum Vitae & Career Timeline**: Dynamic timeline connector lines, categorized skills, credential badges, and peer recommendations.
- **Projects Showcase**: Interactive production project cards with client details, milestone metrics, tech stack tags, and direct live links.
- **Live Firestore Contact Form**: Functional contact form powered by Firebase Cloud Firestore and Anonymous Authentication with backend security validation rules.
- **Google Analytics**: View and monitor how many visitors you have had.
- **Comprehensive Widget Testing**: Integrated test suite verifying desktop, tablet, and mobile responsiveness with 0 static analysis issues.

---

## 🛠️ Architecture & Tech Stack

- **Framework**: [Flutter for Web](https://flutter.dev/multi-platform/web)
- **Language**: [Dart 3](https://dart.dev/)
- **Backend / Database**: [Firebase Cloud Firestore](https://firebase.google.com/docs/firestore)
- **Authentication**: [Firebase Auth](https://firebase.google.com/docs/auth) (Anonymous Sign-In)
- **Hosting**: [Firebase Hosting](https://firebase.google.com/docs/hosting)
- **Typography & Icons**: [Google Fonts (Space Grotesk, JetBrains Mono, Inter)](https://pub.dev/packages/google_fonts), [FontAwesome](https://pub.dev/packages/font_awesome_flutter)

---

## 🚀 Quick Start Guide

### Prerequisites

Ensure you have installed:
1. **Flutter SDK** (v3.8.0 or higher recommended): [Install Flutter](https://docs.flutter.dev/get-started/install)
2. **Google Chrome** (for local web testing)
3. **Node.js & npm** (optional, for Firebase CLI deployment)

### 1. Clone the Repository

```bash
git clone https://github.com/LentPicklehead/MyPortfolio.git
cd MyPortfolio
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run Locally

Launch the web app locally with Chrome:

```bash
flutter run -d chrome
```

---

## 🎨 Adapting This Portfolio for Your Own Use

This codebase was engineered to be completely modular.
You can easily adapt it into your own developer portfolio by following these steps:

### Step 1: Update Your Personal Information & Data

All personal content, bio, social links, metrics, skill groups, projects, work experience, and testimonials are centralized in a single file:

📁 **[`lib/data/portfolio_data.dart`](lib/data/portfolio_data.dart)**

Update the static fields in `PortfolioData`:

```dart
class PortfolioData {
  static const String name = 'Your Name';
  static const String title = 'Full Stack Developer';
  static const String location = 'Your City, Country';
  static const String email = 'your.email@example.com';
  static const String github = 'https://github.com/yourusername';
  static const String linkedin = 'https://www.linkedin.com/in/yourprofile/';
  static const String website = 'https://yourdomain.com';
  
  // Customise your bio, skills, work history, projects, and testimonials here!
}
```
There are a few  places where the data is hard coded into the UI but can be found updated easily.

### Step 2: Customize Colors & Branding

- **Theme Palette**: Colour theme can be edited in **[`lib/theme/app_colors.dart`](lib/theme/app_colors.dart)**.
- **App Title & Splash Screen**: Update **[`web/index.html`](web/index.html)**:
  - Change the `<title>` tag.
  - Customize the logo and status message in the `#app-loader` HTML markup.
  - Update **[`web/manifest.json`](web/manifest.json)** with your app title and icons.

### Step 3: Connect Your Own Firebase Project

To enable the contact form on your own Firebase instance:

1. **Create a Firebase Project**:
   - Go to the [Firebase Console](https://console.firebase.google.com/) and create a new project.
   - Add a **Web** application.

2. **Enable Anonymous Authentication**:
   - In Firebase Console, navigate to **Build > Authentication > Sign-in method**.
   - Enable the **Anonymous** provider and save.

3. **Create Cloud Firestore Database**:
   - Navigate to **Build > Firestore Database** and click **Create Database** (start in production mode).

4. **Configure FlutterFire in your app**:
   - Install the FlutterFire CLI if you haven't already:
     ```bash
     dart pub global activate flutterfire_cli
     ```
   - Run the configuration command in your project directory:
     ```bash
     flutterfire configure
     ```
   - Select your Firebase project and select the **web** platform. This automatically updates `lib/firebase_options.dart` and `firebase.json`.

5. **Deploy Security Rules**:
   - Deploy the provided [`firestore.rules`](firestore.rules) using the Firebase CLI:
     ```bash
     firebase deploy --only firestore:rules
     ```

---

## 🧪 Testing & Code Quality

Run static analysis to verify zero errors or linter warnings:

```bash
flutter analyze
```

Execute the full suite of automated widget and responsive tests:

```bash
flutter test
```

---

## 🌐 Production Build & Deployment

### 1. Build Production Web Assets

Compile the minified, tree-shaken web bundle:

```bash
flutter build web
```

### 2. Deploy to Firebase Hosting

Log in to Firebase CLI and deploy your application:

```bash
firebase login
firebase deploy --only hosting
```

Your portfolio is now live! 🎉

---

## 📂 Project Structure

```
my_portfolio/
├── lib/
│   ├── UI/
│   │   ├── components/       # Reusable UI widgets (FrostedNavBar, HoverCard, StatusBadge, etc.)
│   │   └── pages/            # View pages (HomePage, ProjectsPage, CvPage, ContactPage)
│   ├── data/                 # Centralized portfolio data (portfolio_data.dart)
│   ├── services/             # Firebase Auth, Cloud Firestore, Google Analytics services
│   ├── theme/                # Global styling, color constants, and responsive breakpoints
│   ├── utils/                # Helper utilities (URL launcher, email intent)
│   ├── firebase_options.dart # Firebase client credentials (web)
│   └── main.dart             # App entry point, routes, and shell scaffolding
├── test/                     # Multi-viewport widget and responsiveness tests
├── web/                      # Web entry point with custom HTML/CSS preloader
├── firestore.rules           # Secure Firestore rules for contact form submissions
└── firebase.json             # Firebase Hosting & Firestore deploy configuration
```

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
Feel free to fork, customize, and make it your own! Just please make sure to only display your information and remove mine before doing so.
