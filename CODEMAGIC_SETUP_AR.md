# 🚀 دليل إعداد Codemagic لبناء APK تلقائياً

## ما هو Codemagic؟

**Codemagic** هي منصة سحابية مجانية لبناء تطبيقات Flutter و Android تلقائياً. لا تحتاج لتثبيت أي شيء على جهازك!

---

## 📋 الخطوات (بسيطة جداً!)

### **الخطوة 1: إنشاء حساب GitHub**

1. اذهب إلى https://github.com
2. اضغط "Sign up"
3. أنشئ حساب مجاني (أو استخدم حسابك الموجود)

---

### **الخطوة 2: رفع المشروع على GitHub**

#### **الطريقة الأسهل (عبر الويب):**

1. اذهب إلى https://github.com/new
2. أنشئ repository جديد:
   - **Repository name**: `lugz-al-arab`
   - **Description**: `Arabic Educational Game`
   - اختر **Public** (مهم!)
   - اضغط **Create repository**

3. بعد الإنشاء، ستظهر لك صفحة بتعليمات
4. انسخ الأوامر التالية (ستكون مشابهة):

```bash
# استخراج المشروع أولاً
cd lugz_al_arab_flutter

# تهيئة Git
git init
git add .
git commit -m "Initial commit - Lugz Al-Arab Flutter App"

# ربط مع GitHub (استبدل USERNAME بـ اسم حسابك)
git branch -M main
git remote add origin https://github.com/USERNAME/lugz-al-arab.git
git push -u origin main
```

5. شغّل هذه الأوامر في Terminal/Command Prompt

---

### **الخطوة 3: إعداد Codemagic**

1. اذهب إلى https://codemagic.io
2. اضغط **Sign up** واختر **Sign up with GitHub**
3. اسمح لـ Codemagic بالوصول إلى حسابك
4. بعد التسجيل، ستظهر لك قائمة المشاريع
5. اضغط على **Connect repository**
6. اختر `lugz-al-arab` من القائمة
7. اضغط **Connect**

---

### **الخطوة 4: إعداد البناء**

1. بعد الاتصال، ستظهر صفحة الإعدادات
2. اختر **Android** من القائمة
3. اختر **Flutter** كـ Framework
4. اضغط **Start new build**

---

### **الخطوة 5: بناء APK الأول**

1. في لوحة Codemagic، اضغط **Start new build**
2. اختر **Android Release**
3. اضغط **Build**
4. انتظر 5-10 دقائق حتى ينتهي البناء
5. عندما ينتهي، ستظهر رسالة **Build successful** ✅

---

### **الخطوة 6: تحميل APK**

1. بعد انتهاء البناء، اضغط على **Download APK**
2. سيتم تحميل ملف `app-release.apk` على جهازك
3. نقل الملف إلى هاتفك (عبر USB أو البريد الإلكتروني)

---

### **الخطوة 7: تثبيت APK على الهاتف**

#### **على Android:**

1. انقل ملف `app-release.apk` إلى هاتفك
2. افتح **File Manager** على الهاتف
3. اذهب إلى مجلد التحميلات
4. اضغط على `app-release.apk`
5. اضغط **Install**
6. اضغط **Open** بعد التثبيت

---

## 🔄 البناء التلقائي (الأفضل!)

بعد الإعداد الأول، سيتم بناء APK **تلقائياً** في الحالات التالية:

✅ عندما تدفع (push) تغييرات إلى GitHub  
✅ عندما تنشئ tag جديد  
✅ يومياً في وقت محدد (اختياري)

### **لتفعيل البناء التلقائي:**

1. في Codemagic، اذهب إلى **Settings**
2. اختر **Triggers**
3. فعّل **Automatic builds on push**
4. اختر الفروع التي تريد البناء عليها (main)
5. اضغط **Save**

---

## 📝 كيفية تحديث التطبيق

### **عندما تريد إضافة ألغاز جديدة أو تحديثات:**

1. عدّل الملفات محلياً على جهازك
2. شغّل الأوامر:

```bash
cd lugz_al_arab_flutter
git add .
git commit -m "Add new riddles and features"
git push
```

3. Codemagic سيبني APK جديد **تلقائياً**! 🎉
4. حمّل الملف الجديد من Codemagic

---

## 🎯 الخطوات السريعة (ملخص)

```
1. أنشئ حساب GitHub
2. رفع المشروع على GitHub
3. سجّل في Codemagic بـ GitHub
4. اربط المشروع
5. ابدأ البناء
6. حمّل APK
7. ثبّت على الهاتف
```

---

## ❓ أسئلة شائعة

### **س: هل Codemagic مجاني؟**
**ج:** نعم! 100% مجاني للمشاريع العامة (Public)

### **س: كم وقت يستغرق البناء؟**
**ج:** عادة 5-10 دقائق

### **س: هل يمكن بناء عدة APKs؟**
**ج:** نعم! يمكنك بناء لـ معماريات مختلفة

### **س: هل البيانات آمنة؟**
**ج:** نعم! Codemagic آمنة وموثوقة

### **س: هل أحتاج لتثبيت Flutter؟**
**ج:** لا! كل شيء في السحابة

---

## 🔗 الروابط المهمة

- **Codemagic**: https://codemagic.io
- **GitHub**: https://github.com
- **Flutter Docs**: https://flutter.dev/docs

---

## 📞 الدعم

إذا واجهت أي مشكلة:

1. تحقق من أن المشروع موجود على GitHub
2. تحقق من أن الملفات صحيحة
3. جرّب البناء مرة أخرى
4. اقرأ سجل الأخطاء في Codemagic

---

## ✅ قائمة التحقق

- [ ] حساب GitHub مُنشأ
- [ ] المشروع مرفوع على GitHub
- [ ] حساب Codemagic مُنشأ
- [ ] المشروع مرتبط مع Codemagic
- [ ] البناء الأول نجح
- [ ] APK محمّل على الهاتف
- [ ] التطبيق يعمل بنجاح!

---

**🎉 مبروك! أنت الآن جاهز لبناء APK تلقائياً!**

استمتع بتطبيق لغز العرب! 🚀

---

**آخر تحديث**: 2026-04-19  
**الإصدار**: 1.0.0
