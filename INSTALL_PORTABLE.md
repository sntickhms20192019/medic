# دليل تشغيل النسخة المحمولة (بدون خبرة تقنية)

## المتطلبات
- نظام Windows حديث.
- لا حاجة لتثبيت Python/Node/قاعدة بيانات إذا استخدمت الحزمة المحمولة كما هي (SQLite مضمّنة).

## الملفات التي ستستلمها
- مجلد اسمه `portable_bundle` يحتوي:
  - `.venv_portable` (بيئة جاهزة للتشغيل)
  - `backend/` كود الباكند
  - `frontend/dist` نسخة الواجهة الجاهزة
  - سكربتات التشغيل: `start_backend.cmd` ، `start_frontend.cmd`
  - سكربتات الإعداد: `portable_setup.bat` ، `portable_setup.ps1`
  - (اختياري) ملف `.env.sample`

## خطوات التشغيل السريعة (باستخدام SQLite المضمّنة)
1. انسخ المجلد `portable_bundle` إلى أي مكان على جهازك (مثلاً سطح المكتب).
2. افتح نافذتين:
   - نافذة 1: انقر مرتين على `start_backend.cmd` (سيبقى يعمل، منفذ 8001).
   - نافذة 2: انقر مرتين على `start_frontend.cmd` (سيبقى يعمل، منفذ 4173).
3. افتح المتصفح على: http://localhost:4173
   - الـ API متاح على: http://localhost:8001

> ملاحظة: أول تشغيل قد يستغرق ثوانٍ لتحميل الواجهة.

## استخدام قاعدة بيانات أقوى (اختياري: PostgreSQL)
إذا أردت قاعدة بيانات إنتاجية:
1. ثبّت PostgreSQL من الموقع الرسمي.
2. أنشئ قاعدة ومستخدم:
   ```
   createdb medical_store
   createuser medstore_user --pwprompt
   ```
3. انسخ `.env.sample` إلى `.env` داخل `portable_bundle` وعدّل:
   ```
   DB_URL=postgresql://medstore_user:YOUR_PASS@localhost:5432/medical_store
   ```
4. أعد تشغيل `start_backend.cmd` ثم `start_frontend.cmd`.

## إذا احتجت إعادة بناء الواجهة (غير مطلوب عادة)
- افتح PowerShell في `portable_bundle/frontend`:
  ```
  npm install
  npm run build
  ```

## استكشاف أخطاء سريعة
- إذا لم تعمل الواجهة: تأكد أن نافذة `start_frontend.cmd` ما زالت مفتوحة ولا توجد أخطاء فيها.
- إذا لم يعمل الباكند: تأكد أن نافذة `start_backend.cmd` تعمل ولا يوجد خطأ أحمر؛ المنفذ 8001 غير مشغول.
- منفذ مشغول؟ غيّر رقم المنفذ في السكربت (مثلاً 8002/4174) في ملفات `start_backend.cmd` و`start_frontend.cmd`، ثم أعد التشغيل.

## الدعم
في حال مواجهة مشكلة، التقط صورة للشاشة/الخطأ وشاركني بها للمساعدة.
