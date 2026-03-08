# Sanzo 2036

**Sanzo** is the future of mobile accessories management. Built for the year 2036, this system is an offline-first, AI-powered platform controlled exclusively by its owner, **Adham**, and lead programmer **Ahmed Tarek**.

## ✨ Features
- **Offline-First:** Works entirely without internet. Syncs when connection is restored.
- **On-Device AI:** Inventory prediction, customer service automation, and recommendations run locally via TensorFlow Lite.
- **Cinematic UI:** Rive-powered avatars, neon gradients, and smooth animations—visuals surpassing God of War.
- **Strict Access:** Only two accounts allowed: Adham (Owner) and Ahmed Tarek (Programmer). No one else can log in.
- **Multi-Platform:** Web (PWA), Android APK, Windows EXE.

## 🔧 Tech Stack
- **Flutter** for UI (Web, Android, Windows)
- **Firebase** (Auth, Firestore, Hosting)
- **Rive** for advanced animations
- **TensorFlow Lite** for local AI
- **Hive** for local storage
- **GitHub Actions** for CI/CD

## 👥 Team
- **Adham** – Owner & Visionary
- **Ahmed Tarek** – Lead Programmer (01113955198)

## 🚀 Getting Started
1. Clone the repo.
2. Set up Firebase project and add `google-services.json` / `GoogleService-Info.plist`.
3. Update UIDs in `lib/core/constants/app_constants.dart`.
4. Run `flutter pub get`.
5. Run `flutter run` for your target platform.

## 📦 Build Commands
- **Web PWA:** `flutter build web`
- **Android APK:** `flutter build apk`
- **Windows EXE:** `flutter build windows`

## 🛡️ Security
Only predefined UIDs (Adham and Ahmed) can authenticate. Firebase Security Rules enforce this strictly.

---

**Sanzo 2036** – Not a game. The real future
