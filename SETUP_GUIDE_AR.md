# 📱 دليل الإعداد الكامل - تطبيق لغز العرب

## 📋 المحتويات

1. [المتطلبات](#المتطلبات)
2. [التثبيت على Windows](#التثبيت-على-windows)
3. [التثبيت على Mac](#التثبيت-على-mac)
4. [التثبيت على Linux](#التثبيت-على-linux)
5. [إعداد Android Studio](#إعداد-android-studio)
6. [تشغيل التطبيق](#تشغيل-التطبيق)
7. [بناء APK](#بناء-apk)
8. [النشر على Google Play](#النشر-على-google-play)

---

## المتطلبات

قبل البدء، تأكد من توفر:

- **نظام التشغيل**: Windows 10+ أو Mac OS 10.15+ أو Linux
- **RAM**: 8 GB على الأقل
- **مساحة**: 5 GB على الأقل
- **الإنترنت**: اتصال سريع (لتحميل المكتبات)

---

## التثبيت على Windows

### 1. تثبيت Java Development Kit (JDK)

```bash
# تحميل JDK 11 من:
# https://www.oracle.com/java/technologies/javase-jdk11-downloads.html

# أو استخدام Chocolatey:
choco install jdk11

# التحقق من التثبيت:
java -version
```

### 2. تثبيت Android Studio

```bash
# تحميل من:
# https://developer.android.com/studio

# بعد التثبيت:
# 1. افتح Android Studio
# 2. اذهب إلى SDK Manager
# 3. ثبّت Android SDK API 21+
# 4. ثبّت Android Emulator
```

### 3. تثبيت Flutter

```bash
# تحميل Flutter من:
# https://flutter.dev/docs/get-started/install/windows

# أو استخدام Git:
git clone https://github.com/flutter/flutter.git -b stable

# إضافة Flutter إلى PATH:
# 1. افتح Environment Variables
# 2. أضف مسار Flutter\bin إلى PATH
# 3. أعد تشغيل الكمبيوتر

# التحقق من التثبيت:
flutter doctor
```

### 4. قبول رخص Android

```bash
flutter doctor --android-licenses
# اكتب 'y' للموافقة على جميع الرخص
```

---

## التثبيت على Mac

### 1. تثبيت Xcode

```bash
# تثبيت Xcode Command Line Tools
xcode-select --install

# أو من App Store
# https://apps.apple.com/us/app/xcode/id497799835
```

### 2. تثبيت Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 3. تثبيت Java و Android SDK

```bash
# تثبيت Java
brew install openjdk@11

# تثبيت Android SDK
brew install android-sdk

# تثبيت Android Emulator
brew install android-emulator
```

### 4. تثبيت Flutter

```bash
# تحميل Flutter
git clone https://github.com/flutter/flutter.git -b stable

# إضافة إلى ~/.zshrc أو ~/.bash_profile
export PATH="$PATH:~/flutter/bin"

# تحديث الـ shell
source ~/.zshrc

# التحقق
flutter doctor
```

---

## التثبيت على Linux

### 1. تثبيت المتطلبات الأساسية

```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install -y git curl unzip

# Fedora
sudo dnf install -y git curl unzip
```

### 2. تثبيت Java

```bash
# Ubuntu/Debian
sudo apt-get install -y openjdk-11-jdk

# Fedora
sudo dnf install -y java-11-openjdk

# التحقق
java -version
```

### 3. تثبيت Android SDK

```bash
# تحميل Android SDK Command-line Tools
wget https://dl.google.com/android/repository/commandlinetools-linux-8512546_latest.zip
unzip commandlinetools-linux-8512546_latest.zip

# إعداد المسار
export ANDROID_SDK_ROOT=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin
```

### 4. تثبيت Flutter

```bash
# تحميل Flutter
git clone https://github.com/flutter/flutter.git -b stable

# إضافة إلى ~/.bashrc
export PATH="$PATH:$HOME/flutter/bin"

# تحديث الـ shell
source ~/.bashrc

# التحقق
flutter doctor
```

---

## إعداد Android Studio

### خطوات الإعداد

1. **افتح Android Studio**
2. **اذهب إلى Tools → SDK Manager**
3. **في SDK Platforms، ثبّت**:
   - Android 12 (API 31)
   - Android 11 (API 30)
   - Android 10 (API 29)
   - Android 5.0 (API 21) - الحد الأدنى

4. **في SDK Tools، ثبّت**:
   - Android SDK Build-Tools
   - Android Emulator
   - Android SDK Platform-Tools
   - Google Play Services

5. **إنشاء محاكي**:
   - اذهب إلى AVD Manager
   - اضغط "Create Virtual Device"
   - اختر Pixel 4 أو أي جهاز آخر
   - اختر API 30 أو أحدث
   - اضغط "Finish"

---

## تشغيل التطبيق

### الخطوة 1: استنساخ المشروع

```bash
# انسخ مجلد lugz_al_arab_flutter إلى مكان آمن
cd lugz_al_arab_flutter
```

### الخطوة 2: تثبيت المكتبات

```bash
flutter pub get
```

### الخطوة 3: التحقق من الأجهزة

```bash
flutter devices
```

### الخطوة 4: تشغيل التطبيق

```bash
# على محاكي أو جهاز متصل
flutter run

# مع تفاصيل أكثر
flutter run -v

# على جهاز معين
flutter run -d <device_id>
```

### الخطوة 5: الاختبار

- اختبر جميع الشاشات
- اختبر نظام العملات
- اختبر المكافأة اليومية
- تأكد من عمل RTL بشكل صحيح

---

## بناء APK

### بناء APK للإصدار النهائي

```bash
# بناء APK
flutter build apk --release

# سيتم حفظ الملف في:
# build/app/outputs/flutter-apk/app-release.apk
```

### بناء APK لأجهزة متعددة

```bash
# بناء APK منفصل لكل معمارية
flutter build apk --split-per-abi

# الملفات ستكون في:
# build/app/outputs/flutter-apk/
# - app-armeabi-v7a-release.apk
# - app-arm64-v8a-release.apk
# - app-x86-release.apk
# - app-x86_64-release.apk
```

### بناء App Bundle (للـ Google Play)

```bash
# بناء App Bundle
flutter build appbundle --release

# سيتم حفظ الملف في:
# build/app/outputs/bundle/release/app-release.aab
```

---

## تثبيت APK على الهاتف

### الطريقة 1: استخدام Flutter

```bash
# تثبيت مباشر
flutter install

# أو مع تفاصيل
flutter install -v
```

### الطريقة 2: استخدام ADB

```bash
# تثبيت APK
adb install build/app/outputs/flutter-apk/app-release.apk

# إعادة تثبيت (إذا كان مثبتاً)
adb install -r build/app/outputs/flutter-apk/app-release.apk

# إلغاء التثبيت
adb uninstall com.lugzalarab.app
```

### الطريقة 3: نقل الملف يدوياً

```bash
# انقل ملف APK إلى الهاتف
adb push build/app/outputs/flutter-apk/app-release.apk /sdcard/

# ثم افتح الملف على الهاتف وثبّته
```

---

## النشر على Google Play

### الخطوة 1: إنشاء حساب Google Play

1. اذهب إلى https://play.google.com/console
2. اضغط "Create app"
3. أدخل اسم التطبيق واللغة والفئة

### الخطوة 2: إعداد التوقيع

```bash
# إنشاء مفتاح توقيع
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key

# أو استخدام Flutter
flutter build appbundle --release
```

### الخطوة 3: تحميل App Bundle

1. اذهب إلى Google Play Console
2. اختر التطبيق
3. اذهب إلى "Release" → "Production"
4. اضغط "Create new release"
5. حمّل ملف App Bundle
6. أضف وصف الإصدار
7. اضغط "Review release"
8. اضغط "Start rollout to Production"

---

## حل المشاكل الشائعة

### المشكلة 1: "flutter: command not found"

**الحل**:
```bash
# تحقق من PATH
echo $PATH

# أضف Flutter إلى PATH
export PATH="$PATH:/path/to/flutter/bin"

# أو أضفه بشكل دائم في ~/.bashrc أو ~/.zshrc
```

### المشكلة 2: "No devices found"

**الحل**:
```bash
# تحقق من الأجهزة المتصلة
adb devices

# فعّل وضع المطور على الهاتف:
# 1. اذهب إلى Settings
# 2. اذهب إلى About Phone
# 3. اضغط Build Number 7 مرات
# 4. اذهب إلى Developer Options
# 5. فعّل USB Debugging

# أو استخدم محاكي
flutter emulators --launch <emulator_id>
```

### المشكلة 3: "Build failed"

**الحل**:
```bash
# نظّف المشروع
flutter clean

# ثبّت المكتبات من جديد
flutter pub get

# حاول البناء مرة أخرى
flutter run
```

### المشكلة 4: "SDK location not found"

**الحل**:
```bash
# إنشاء ملف local.properties
cd android
echo "sdk.dir=/path/to/android/sdk" > local.properties
cd ..
```

### المشكلة 5: "Gradle build failed"

**الحل**:
```bash
# حدّث Gradle
flutter pub upgrade

# أو استخدم Gradle wrapper
./gradlew clean build
```

---

## نصائح مهمة

✅ **استخدم محاكي بدلاً من الهاتف** في البداية  
✅ **احفظ مفتاح التوقيع** في مكان آمن  
✅ **اختبر على أجهزة حقيقية** قبل النشر  
✅ **استخدم ProGuard** لتقليل حجم APK  
✅ **قلّل الصور** لتقليل حجم التطبيق  

---

## الموارد المفيدة

- [Flutter Documentation](https://flutter.dev/docs)
- [Android Developer](https://developer.android.com)
- [Google Play Console](https://play.google.com/console)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)

---

**تم إنشاء هذا الدليل بواسطة Manus**  
**الإصدار**: 1.0.0  
**آخر تحديث**: 2026-04-19
