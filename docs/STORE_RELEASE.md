# دليل النشر على Google Play و App Store

> الكود وحده مش كفاية للنشر: فيه خطوات لازم تتم من حساباتكم (حسابات المطورين، مفاتيح التوقيع، الشهادات). الدليل ده يمشّيكم عليها بالترتيب.

## 0) قبل أي حاجة
- [ ] حساب **Google Play Console** (رسم تسجيل لمرة واحدة) وحساب **Apple Developer Program** (اشتراك سنوي).
- [ ] اختاروا **معرّف التطبيق** وما يتغيرش بعد النشر، مثال: `org.medicazone.app` (أندرويد: applicationId، آيفون: Bundle ID).
- [ ] الخادم (API + الإدارة) شغّال على **HTTPS** ومعاه نسخ احتياطية.
- [ ] **سياسة خصوصية** منشورة على رابط عام (مسودة في `docs/privacy-policy-ar.md` تتراجع قانونيًا).
- [ ] ربط التطبيق بالـ API (بدل البيانات التجريبية) واختباره على أجهزة حقيقية.

## 1) تجهيز المشروع (مرة واحدة)
```
flutter create . --platforms=android,ios --org org.medicazone --project-name medicazone_app
flutter pub get
dart run flutter_launcher_icons        # أيقونات التطبيق من assets/icon
dart run flutter_native_splash:create  # شاشة البداية
```
- غيّروا الاسم الظاهر: أندرويد `android/app/src/main/AndroidManifest.xml` (`android:label="ميديكازون"`)، وآيفون `ios/Runner/Info.plist` (`CFBundleDisplayName`).
- أضيفوا صلاحية الإنترنت لأندرويد في الـ Manifest (`<uses-permission android:name="android.permission.INTERNET"/>`) — مطلوبة للنسخة النهائية.
- ارفعوا `version` في `pubspec.yaml` (الرقم بعد `+` هو versionCode/build number ولازم يزيد مع كل رفع).

## 2) أندرويد — Google Play
1. أنشئوا مفتاح التوقيع (احتفظوا به ونسخة احتياطية منه، لو ضاع مش هتقدروا تحدّثوا التطبيق):
   ```
   keytool -genkey -v -keystore ~/medicazone-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. انسخوا `docs/key.properties.example` إلى `android/key.properties` واملأوه، واربطوه في `android/app/build.gradle(.kts)` حسب [دليل Flutter الرسمي للتوقيع](https://docs.flutter.dev/deployment/android#sign-the-app). **ما ترفعوش `key.properties` ولا `.jks` على Git.**
3. ابنوا الحزمة: `flutter build appbundle --release` → `build/app/outputs/bundle/release/app-release.aab`.
4. في Play Console: أنشئوا التطبيق، فعّلوا **Play App Signing**، ارفعوا الـ AAB على مسار **Internal testing** أولًا.
5. أكملوا: بيانات المتجر (`store/listing-ar.md`)، **Data safety** (انظر القسم 4)، **Content rating**، **Target audience**، و**Health apps declaration** (التطبيق طبي/صحي).
6. الحسابات الشخصية الجديدة بتحتاج **اختبار مغلق** بعدد مختبرين لمدة محددة قبل الإنتاج؛ تأكدوا من الشروط الحالية في Play Console.

## 3) آيفون — App Store
1. في [developer.apple.com](https://developer.apple.com) سجّلوا الـ **Bundle ID**، وأنشئوا التطبيق في **App Store Connect** بنفس المعرّف.
2. افتحوا `ios/Runner.xcworkspace` في Xcode (على Mac): اختاروا **Team**، فعّلوا **Automatically manage signing**، وحدّدوا الـ Bundle ID والإصدار.
3. ابنوا وارفعوا: `flutter build ipa --release` ثم ارفعوا من Xcode Organizer أو Transporter، وابدأوا بـ **TestFlight**.
4. في App Store Connect: لقطات الشاشة (6.9" و6.5" iPhone كحد أدنى حاليًا)، الوصف، **App Privacy** (القسم 4)، التصنيف العمري، ورابط سياسة الخصوصية.
5. **ملاحظات المراجعة (App Review Notes):** اشرحوا إن المحتوى توعوي وإن الحجز طلب تواصل مع العيادة، وإن التطبيق لا يقدّم تشخيصًا. أطباء ميديكازون موثّقون: جهزوا ما يثبت ترخيص من يظهر كطبيب لو طُلب.
6. مراجعة آبل للتطبيقات الطبية دقيقة: لازم تنبيه واضح إن المحتوى لا يغني عن استشارة الطبيب (موجود في شاشة البحث، ويُفضّل إضافته في "عن ميديكازون" والإعدادات).

## 4) إجابات نماذج الخصوصية (بحسب النسخة الحالية — راجعوها لو أضفتم ميزات)
- **بيانات تُجمع:** الاسم ورقم الهاتف وسبب الزيارة (عند إرسال طلب حجز فقط). تُستخدم لتواصل فريق ميديكازون وتأكيد الموعد. غير مرتبطة بإعلانات.
- **بدون:** تتبّع إعلاني، مشاركة مع أطراف إعلانية، بيانات موقع، بيانات صحية مخزّنة في التطبيق.
- **التشفير أثناء النقل:** نعم (HTTPS). **طلب حذف البيانات:** لازم تجهزوا وسيلة (بريد/نموذج) وتذكروها في السياسة.
- لو أضفتم **تسجيل دخول** أو **تحليلات** (Firebase/Google Analytics) أو **إشعارات**: حدّثوا النماذج والسياسة.

## 5) قائمة قبل الإرسال
- [ ] اسم التطبيق والأيقونة وشاشة البداية صح على الجهازين.
- [ ] لا توجد أرقام/نصوص تجريبية (`—`، أقواس، "قريبًا") في شاشات الإنتاج.
- [ ] كل الروابط (سياسة الخصوصية، التواصل) تعمل.
- [ ] تجربة على جهاز أندرويد قديم وآيفون صغير الشاشة، واتجاه RTL سليم.
- [ ] حساب تجريبي/تعليمات للمراجعين لو فيه أجزاء محمية.
