#!/usr/bin/env bash
# بناء APK محليًا (يحتاج Flutter + Android SDK). للبناء بدون إعداد: استخدم GitHub Actions (README).
set -euo pipefail
flutter create . --platforms=android --org org.medicazone --project-name medicazone_app
M=android/app/src/main/AndroidManifest.xml
sed -i.bak 's/android:label="[^"]*"/android:label="ميديكازون"/' "$M"
grep -q 'android.permission.INTERNET' "$M" || sed -i.bak '0,/<manifest[^>]*>/s//&\n    <uses-permission android:name="android.permission.INTERNET"\/>/' "$M"
rm -f "$M.bak"
flutter pub get
dart run flutter_launcher_icons
flutter build apk --release
echo "APK: build/app/outputs/flutter-apk/app-release.apk"
