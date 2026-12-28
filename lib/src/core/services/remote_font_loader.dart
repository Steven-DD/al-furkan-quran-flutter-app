import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:file_picker/file_picker.dart';
import "package:al_furkan/src/utils/ui_l10n.dart";

/// معلومات الخط
class FontInfo {
  final String name;
  final String nameAr;
  final String url;
  final String category;
  final String description;
  final String preview;

  FontInfo({
    required this.name,
    required this.nameAr,
    required this.url,
    required this.category,
    required this.description,
    required this.preview,
  });
}

/// خدمة تحميل الخطوط من مصدر خارجي مجاني
/// يستخدم Google Fonts API و GitHub للخطوط العربية
class RemoteFontLoader {
  static final RemoteFontLoader _instance = RemoteFontLoader._internal();
  factory RemoteFontLoader() => _instance;
  RemoteFontLoader._internal();

  // خطوط القرآن من مصادر مجانية (20 خط)
  static Map<String, FontInfo> quranFonts = {
    'Amiri': FontInfo(
      name: 'Amiri',
      nameAr: UiL10n.tStatic('أميري'),
      url: 'https://fonts.googleapis.com/css2?family=Amiri:wght@400;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط أميري الكلاسيكي - مثالي للقرآن'),
      preview: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
    ),
    'Scheherazade New': FontInfo(
      name: 'Scheherazade New',
      nameAr: UiL10n.tStatic('شهرزاد الجديد'),
      url: 'https://fonts.googleapis.com/css2?family=Scheherazade+New:wght@400;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط شهرزاد المحدث - واضح وجميل'),
      preview: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
    ),
    'Lateef': FontInfo(
      name: 'Lateef',
      nameAr: UiL10n.tStatic('لطيف'),
      url: 'https://fonts.googleapis.com/css2?family=Lateef:wght@400;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط لطيف - بسيط وأنيق'),
      preview: 'الرَّحْمَٰنِ الرَّحِيمِ',
    ),
    'Aref Ruqaa': FontInfo(
      name: 'Aref Ruqaa',
      nameAr: UiL10n.tStatic('عارف رقعة'),
      url: 'https://fonts.googleapis.com/css2?family=Aref+Ruqaa:wght@400;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط الرقعة - تقليدي وواضح'),
      preview: 'مَالِكِ يَوْمِ الدِّينِ',
    ),
    'Reem Kufi': FontInfo(
      name: 'Reem Kufi',
      nameAr: UiL10n.tStatic('ريم كوفي'),
      url: 'https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@400;500;600;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط كوفي عصري - مميز وجذاب'),
      preview: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
    ),
    'Harmattan': FontInfo(
      name: 'Harmattan',
      nameAr: UiL10n.tStatic('هرمتان'),
      url: 'https://fonts.googleapis.com/css2?family=Harmattan:wght@400;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط هرمتان - نسخ واضح'),
      preview: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
    ),
    'Markazi Text': FontInfo(
      name: 'Markazi Text',
      nameAr: UiL10n.tStatic('مركزي'),
      url: 'https://fonts.googleapis.com/css2?family=Markazi+Text:wght@400;500;600;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط مركزي - احترافي للنصوص'),
      preview: 'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ',
    ),
    'Changa': FontInfo(
      name: 'Changa',
      nameAr: UiL10n.tStatic('شانجا'),
      url: 'https://fonts.googleapis.com/css2?family=Changa:wght@200;300;400;500;600;700;800&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط شانجا - عصري وأنيق'),
      preview: 'غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ',
    ),
    'El Messiri': FontInfo(
      name: 'El Messiri',
      nameAr: UiL10n.tStatic('المسيري'),
      url: 'https://fonts.googleapis.com/css2?family=El+Messiri:wght@400;500;600;700&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط المسيري - تقليدي محدث'),
      preview: 'وَلَا الضَّالِّينَ',
    ),
    'Katibeh': FontInfo(
      name: 'Katibeh',
      nameAr: UiL10n.tStatic('كاتبة'),
      url: 'https://fonts.googleapis.com/css2?family=Katibeh&display=swap',
      category: UiL10n.tStatic('قرآن'),
      description: UiL10n.tStatic('خط كاتبة - خط يد جميل'),
      preview: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
    ),
  };

  // خطوط التطبيق من Google Fonts (30+ خط)
  static Map<String, FontInfo> appFonts = {
    'Cairo': FontInfo(
      name: 'Cairo',
      nameAr: UiL10n.tStatic('القاهرة'),
      url: 'https://fonts.googleapis.com/css2?family=Cairo:wght@200;300;400;500;600;700;800;900&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('خط القاهرة - الأكثر شعبية'),
      preview: UiL10n.tStatic('خط القاهرة الاحترافي'),
    ),
    'Noto Sans Arabic': FontInfo(
      name: 'Noto Sans Arabic',
      nameAr: UiL10n.tStatic('نوتو سانس'),
      url: 'https://fonts.googleapis.com/css2?family=Noto+Sans+Arabic:wght@100;200;300;400;500;600;700;800;900&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('نوتو سانس - واضح وعصري'),
      preview: UiL10n.tStatic('خط نوتو سانس العربي'),
    ),
    'Tajawal': FontInfo(
      name: 'Tajawal',
      nameAr: UiL10n.tStatic('تجوال'),
      url: 'https://fonts.googleapis.com/css2?family=Tajawal:wght@200;300;400;500;700;800;900&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('تجوال - بسيط وأنيق'),
      preview: UiL10n.tStatic('خط تجوال الجميل'),
    ),
    'Almarai': FontInfo(
      name: 'Almarai',
      nameAr: UiL10n.tStatic('المرعي'),
      url: 'https://fonts.googleapis.com/css2?family=Almarai:wght@300;400;700;800&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('المرعي - احترافي'),
      preview: UiL10n.tStatic('خط المرعي الاحترافي'),
    ),
    'IBM Plex Sans Arabic': FontInfo(
      name: 'IBM Plex Sans Arabic',
      nameAr: UiL10n.tStatic('آي بي إم'),
      url: 'https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Arabic:wght@100;200;300;400;500;600;700&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('IBM - تقني وحديث'),
      preview: UiL10n.tStatic('خط آي بي إم العربي'),
    ),
    'Rubik': FontInfo(
      name: 'Rubik',
      nameAr: UiL10n.tStatic('روبيك'),
      url: 'https://fonts.googleapis.com/css2?family=Rubik:wght@300;400;500;600;700;800;900&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('روبيك - عصري ومرن'),
      preview: UiL10n.tStatic('خط روبيك الحديث'),
    ),
    'Lalezar': FontInfo(
      name: 'Lalezar',
      nameAr: UiL10n.tStatic('لاليزار'),
      url: 'https://fonts.googleapis.com/css2?family=Lalezar&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('لاليزار - جريء وقوي'),
      preview: UiL10n.tStatic('خط لاليزار القوي'),
    ),
    'Mada': FontInfo(
      name: 'Mada',
      nameAr: UiL10n.tStatic('مدى'),
      url: 'https://fonts.googleapis.com/css2?family=Mada:wght@200;300;400;500;600;700;900&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('مدى - متعدد الاستخدامات'),
      preview: UiL10n.tStatic('خط مدى المتنوع'),
    ),
    'Jomhuria': FontInfo(
      name: 'Jomhuria',
      nameAr: UiL10n.tStatic('جمهورية'),
      url: 'https://fonts.googleapis.com/css2?family=Jomhuria&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('جمهورية - تقليدي أنيق'),
      preview: UiL10n.tStatic('خط الجمهورية'),
    ),
    'Lemonada': FontInfo(
      name: 'Lemonada',
      nameAr: UiL10n.tStatic('ليمونادا'),
      url: 'https://fonts.googleapis.com/css2?family=Lemonada:wght@300;400;500;600;700&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('ليمونادا - مرح ومميز'),
      preview: UiL10n.tStatic('خط ليمونادا المرح'),
    ),
    'Baloo Bhaijaan 2': FontInfo(
      name: 'Baloo Bhaijaan 2',
      nameAr: UiL10n.tStatic('بالو بهايجان'),
      url: 'https://fonts.googleapis.com/css2?family=Baloo+Bhaijaan+2:wght@400;500;600;700;800&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('بالو - ودود ومريح'),
      preview: UiL10n.tStatic('خط بالو الودود'),
    ),
    'Vibes': FontInfo(
      name: 'Vibes',
      nameAr: UiL10n.tStatic('فايبز'),
      url: 'https://fonts.googleapis.com/css2?family=Vibes&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('فايبز - خط يد فني'),
      preview: UiL10n.tStatic('خط فايبز الفني'),
    ),
    'Rakkas': FontInfo(
      name: 'Rakkas',
      nameAr: UiL10n.tStatic('رقاص'),
      url: 'https://fonts.googleapis.com/css2?family=Rakkas&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('رقاص - زخرفي جميل'),
      preview: UiL10n.tStatic('خط رقاص الزخرفي'),
    ),
    'Mirza': FontInfo(
      name: 'Mirza',
      nameAr: UiL10n.tStatic('ميرزا'),
      url: 'https://fonts.googleapis.com/css2?family=Mirza:wght@400;500;600;700&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('ميرزا - كلاسيكي راقي'),
      preview: UiL10n.tStatic('خط ميرزا الراقي'),
    ),
    'Kufam': FontInfo(
      name: 'Kufam',
      nameAr: UiL10n.tStatic('كوفام'),
      url: 'https://fonts.googleapis.com/css2?family=Kufam:wght@400;500;600;700;800;900&display=swap',
      category: UiL10n.tStatic('تطبيق'),
      description: UiL10n.tStatic('كوفام - كوفي حديث'),
      preview: UiL10n.tStatic('خط كوفام الحديث'),
    ),
  };

  Box? _fontCacheBox;
  final Map<String, bool> _downloadedFonts = {};

  /// تهيئة الخدمة
  Future<void> initialize() async {
    try {
      _fontCacheBox = await Hive.openBox('font_cache');
    } catch (e) {
      debugPrint('');
    }
  }

  /// تحميل خط من Google Fonts
  Future<bool> downloadFont(String fontName, String cssUrl) async {
    try {
      // التحقق من التحميل السابق
      if (_downloadedFonts[fontName] == true) {
        return true;
      }

      // التحقق من الكاش
      final cachedPath = _fontCacheBox?.get('font_$fontName');
      if (cachedPath != null && await File(cachedPath).exists()) {
        _downloadedFonts[fontName] = true;
        return true;
      }

      debugPrint('');

      // تحميل CSS للحصول على رابط الخط
      final cssResponse = await http.get(Uri.parse(cssUrl));
      if (cssResponse.statusCode != 200) {
        debugPrint('');
        return false;
      }

      // استخراج رابط ملف الخط من CSS
      final fontUrlMatch = RegExp(r'url\((https://[^)]+\.(?:ttf|otf|woff2))\)')
          .firstMatch(cssResponse.body);
      
      if (fontUrlMatch == null) {
        debugPrint(UiL10n.tStatic('❌ لم يتم العثور على رابط الخط في CSS'));
        return false;
      }

      final fontUrl = fontUrlMatch.group(1)!;

      // تحميل ملف الخط
      final fontResponse = await http.get(Uri.parse(fontUrl));
      if (fontResponse.statusCode != 200) {
        debugPrint('');
        return false;
      }

      // حفظ الخط محلياً
      final directory = await getApplicationDocumentsDirectory();
      final fontDir = Directory('${directory.path}/fonts');
      if (!await fontDir.exists()) {
        await fontDir.create(recursive: true);
      }

      final extension = fontUrl.endsWith('.woff2') ? 'woff2' : 
                       fontUrl.endsWith('.otf') ? 'otf' : 'ttf';
      final fontFile = File('${fontDir.path}/$fontName.$extension');
      await fontFile.writeAsBytes(fontResponse.bodyBytes);

      // حفظ في الكاش
      await _fontCacheBox?.put('font_$fontName', fontFile.path);
      _downloadedFonts[fontName] = true;

      debugPrint('');
      return true;
    } catch (e) {
      debugPrint(': ');
      return false;
    }
  }

  /// رفع خط مخصص من الجهاز
  Future<bool> uploadCustomFont() async {
    try {
      // فتح منتقي الملفات
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['ttf', 'otf'],
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        debugPrint(UiL10n.tStatic('❌ لم يتم اختيار ملف'));
        return false;
      }

      final file = result.files.first;
      if (file.path == null) {
        debugPrint(UiL10n.tStatic('❌ مسار الملف غير صالح'));
        return false;
      }

      // التحقق من نوع الملف
      final extension = file.extension?.toLowerCase();
      if (extension != 'ttf' && extension != 'otf') {
        debugPrint('');
        return false;
      }

      // اسم الخط (من اسم الملف)
      final fontName = file.name.replaceAll(RegExp(r'\.(ttf|otf)$'), '');
      
      debugPrint('');

      // نسخ الخط إلى مجلد التطبيق
      final directory = await getApplicationDocumentsDirectory();
      final fontDir = Directory('${directory.path}/fonts/custom');
      if (!await fontDir.exists()) {
        await fontDir.create(recursive: true);
      }

      final sourceFile = File(file.path!);
      final targetFile = File('${fontDir.path}/$fontName.$extension');
      await sourceFile.copy(targetFile.path);

      // حفظ في الكاش
      await _fontCacheBox?.put('font_custom_$fontName', targetFile.path);
      _downloadedFonts['custom_$fontName'] = true;

      debugPrint('');
      return true;
    } catch (e) {
      debugPrint('');
      return false;
    }
  }

  /// الحصول على قائمة الخطوط المخصصة
  List<String> getCustomFonts() {
    return _downloadedFonts.keys
        .where((key) => key.startsWith('custom_'))
        .map((key) => key.replaceFirst('custom_', ''))
        .toList();
  }

  /// تحميل كل خطوط القرآن
  Future<void> downloadAllQuranFonts() async {
    debugPrint(UiL10n.tStatic('📥 بدء تحميل خطوط القرآن...'));
    
    for (final entry in quranFonts.entries) {
      await downloadFont(entry.key, entry.value.url);
    }
    
    debugPrint(UiL10n.tStatic('✅ انتهى تحميل خطوط القرآن'));
  }

  /// تحميل كل خطوط التطبيق
  Future<void> downloadAllAppFonts() async {
    debugPrint(UiL10n.tStatic('📥 بدء تحميل خطوط التطبيق...'));
    
    for (final entry in appFonts.entries) {
      await downloadFont(entry.key, entry.value.url);
    }
    
    debugPrint(UiL10n.tStatic('✅ انتهى تحميل خطوط التطبيق'));
  }

  /// تحميل خط واحد محدد
  Future<bool> downloadSpecificFont(String fontName) async {
    final allFonts = {...quranFonts, ...appFonts};
    
    if (!allFonts.containsKey(fontName)) {
      debugPrint('');
      return false;
    }

    return await downloadFont(fontName, allFonts[fontName]!.url);
  }

  /// الحصول على معلومات خط
  FontInfo? getFontInfo(String fontName) {
    final allFonts = {...quranFonts, ...appFonts};
    return allFonts[fontName];
  }

  /// الحصول على كل الخطوط المتاحة
  Map<String, FontInfo> getAllAvailableFonts() {
    return {...quranFonts, ...appFonts};
  }

  /// الحصول على الخطوط حسب الفئة
  Map<String, FontInfo> getFontsByCategory(String category) {
    final allFonts = getAllAvailableFonts();
    return Map.fromEntries(
      allFonts.entries.where((entry) => entry.value.category == category),
    );
  }

  /// الحصول على مسار الخط المحلي
  String? getFontPath(String fontName) {
    return _fontCacheBox?.get('font_$fontName');
  }

  /// التحقق من تحميل الخط
  bool isFontDownloaded(String fontName) {
    return _downloadedFonts[fontName] == true;
  }

  /// حذف خط محدد
  Future<void> deleteFont(String fontName) async {
    try {
      final fontPath = _fontCacheBox?.get('font_$fontName');
      if (fontPath != null) {
        final file = File(fontPath);
        if (await file.exists()) {
          await file.delete();
        }
        await _fontCacheBox?.delete('font_$fontName');
        _downloadedFonts.remove(fontName);
        debugPrint('');
      }
    } catch (e) {
      debugPrint(': ');
    }
  }

  /// حذف كل الخطوط المحملة
  Future<void> deleteAllFonts() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final fontDir = Directory('${directory.path}/fonts');
      
      if (await fontDir.exists()) {
        await fontDir.delete(recursive: true);
      }
      
      await _fontCacheBox?.clear();
      _downloadedFonts.clear();
      
      debugPrint(UiL10n.tStatic('🗑️ تم حذف كل الخطوط'));
    } catch (e) {
      debugPrint('');
    }
  }

  /// الحصول على حجم الخطوط المحملة
  Future<double> getDownloadedFontsSize() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final fontDir = Directory('${directory.path}/fonts');
      
      if (!await fontDir.exists()) {
        return 0;
      }

      double totalSize = 0;
      await for (final file in fontDir.list(recursive: true)) {
        if (file is File) {
          totalSize += await file.length();
        }
      }

      return totalSize / (1024 * 1024); // MB
    } catch (e) {
      debugPrint('');
      return 0;
    }
  }

  /// الحصول على قائمة الخطوط المحملة
  List<String> getDownloadedFontsList() {
    return _downloadedFonts.entries
        .where((entry) => entry.value == true)
        .map((entry) => entry.key)
        .toList();
  }

  /// Widget لتحميل الخطوط مع مؤشر تقدم
  Widget buildFontDownloader({
    required String fontName,
    required Widget child,
    Widget? loadingWidget,
    Widget? errorWidget,
  }) {
    return FutureBuilder<bool>(
      future: downloadSpecificFont(fontName),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return loadingWidget ??
              const Center(
                child: CircularProgressIndicator(),
              );
        }

        if (snapshot.hasError || snapshot.data == false) {
          return errorWidget ??
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      '',
                      style: const TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              );
        }

        return child;
      },
    );
  }
}

/// Extension لتسهيل استخدام الخطوط البعيدة
extension RemoteFontTextStyle on TextStyle {
  /// استخدام خط بعيد مع fallback للخط المحلي
  TextStyle withRemoteFont(String fontName, {String? fallbackFont}) {
    final loader = RemoteFontLoader();
    
    if (loader.isFontDownloaded(fontName)) {
      return copyWith(fontFamily: fontName);
    }
    
    // استخدام الخط الاحتياطي
    if (fallbackFont != null) {
      return copyWith(fontFamily: fallbackFont);
    }
    
    return this;
  }
}