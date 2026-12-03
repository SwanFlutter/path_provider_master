# راهنمای سریع — Path Provider Master

پلاگین دسترسی به مسیرهای سیستمی در فلاتر — اندروید، iOS، ویندوز، مک، لینوکس و وب

## نصب

```yaml
dependencies:
  path_provider_master: ^1.0.4
```

```bash
flutter pub get
```

- **فلاتر:** 3.3 به بالا
- **اندروید:** API 21+
- **iOS:** 12+  |  **macOS:** 10.14+  |  **ویندوز:** 10+  |  **لینوکس:** Ubuntu 20.04+

## شروع سریع

```dart
import 'dart:io';
import 'package:path_provider_master/path_provider_master.dart';

Future<void> main() async {
  // نسخه سیستم‌عامل
  print(await PathProviderMaster.getPlatformVersion());

  // پوشه اسناد برنامه
  final docs = await PathProviderMaster.getApplicationDocumentsDirectory();
  if (docs != null) {
    final file = File('${docs.path}/note.txt');
    await file.writeAsString('سلام دنیا');
  }

  // پوشه عمومی تصاویر (اندروید: /storage/emulated/0/Pictures)
  final pics = await PathProviderMaster.getPublicPicturesDirectory();
  print(pics?.path);
}
```

**نکته:** همه متدها **استاتیک** هستند و نیازی به ساخت instance نیست.
همچنین همه متدها `null` برمی‌گردانند اگر مسیر روی آن پلتفرم موجود نباشد؛
همیشه null-check کنید.

## جدول متدها

| متد | اندروید | iOS | ویندوز | مک | لینوکس | وب |
|-----|---------|-----|--------|-----|--------|-----|
| `getTemporaryDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getApplicationSupportDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getLibraryDirectory()` | ❌ | ✅ | ❌ | ✅ | ❌ | ❌ |
| `getApplicationDocumentsDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getExternalStorageDirectory()` | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| `getExternalCacheDirectories()` | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| `getExternalStorageDirectories()` | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| `getDownloadsDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getPublicPicturesDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getPublicVideosDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getPublicMusicDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getPublicDownloadsDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getPublicDocumentsDirectory()` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅* |
| `getPublicDCIMDirectory()` | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| `getStorageRootDirectory()` | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |

`*` روی وب مسیرها مجازی هستند (مپ شده به IndexedDB/localStorage) —
راهنمای کامل: [WEB_USAGE_GUIDE.md](WEB_USAGE_GUIDE.md)

## مثال‌های کاربردی

### ذخیره عکس در گالری (اندروید)

```dart
Future<void> savePhoto(Uint8List bytes) async {
  final dir = await PathProviderMaster.getPublicPicturesDirectory();
  if (dir == null) return;

  final file = File('${dir.path}/photo_${DateTime.now().millisecondsSinceEpoch}.jpg');
  await file.writeAsBytes(bytes);
}
```

### ریشه حافظه اندروید

```dart
final root = await PathProviderMaster.getStorageRootDirectory();
// مثلاً: /storage/emulated/0
// روی همه برندها (سامسونگ، شیائومی، هوآوی و…) درست کار می‌کند
```

### پاک کردن کش

```dart
final temp = await PathProviderMaster.getTemporaryDirectory();
if (temp != null && await temp.exists()) {
  await for (final e in temp.list()) {
    await e.delete(recursive: true);
  }
}
```

## مجوزها

مسیرهای اختصاصی اپ بدون هیچ مجوزی کار می‌کنند. برای پوشه‌های عمومی اندروید
به `READ_/WRITE_EXTERNAL_STORAGE` (و در اندروید ۱۱ به بالا برای نوشتن مستقیم،
`MANAGE_EXTERNAL_STORAGE`) نیاز دارید.

راهنمای کامل: [PERMISSIONS_GUIDE.md](PERMISSIONS_GUIDE.md)

## نکات مهم

1. **همیشه null-check کنید** — بعضی مسیرها روی بعضی پلتفرم‌ها نیستند.
2. **پوشه را بسازید** — قبل از نوشتن فایل، `dir.create(recursive: true)`.
3. **اندروید ۱۰+** — نوشتن مستقیم در مسیرهای عمومی نیازمند مجوز است؛ خودِ
   مسیر همیشه درست برمی‌گردد.
4. **وب** — مسیرها واقعی نیستند؛ برای ذخیره واقعی از IndexedDB استفاده کنید.

## لینک‌ها

- [مستندات کامل API](API_DOCUMENTATION.md)
- [راهنمای مجوزها](PERMISSIONS_GUIDE.md)
- [راهنمای وب](WEB_USAGE_GUIDE.md)
- [جزئیات پیاده‌سازی](IMPLEMENTATION_SUMMARY.md)
