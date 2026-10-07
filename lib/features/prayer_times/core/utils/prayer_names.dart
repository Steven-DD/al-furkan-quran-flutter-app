import 'package:adhan_dart/adhan_dart.dart';
import "package:al_furkan/src/utils/ui_l10n.dart";

/// 📝 أسماء الصلوات بالعربية والإنجليزية
class PrayerNames {
  /// Get Arabic name for prayer
  static String getArabicName(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return UiL10n.tStatic('الفجر');
      case Prayer.sunrise:
        return UiL10n.tStatic('الشروق');
      case Prayer.dhuhr:
        return UiL10n.tStatic('الظهر');
      case Prayer.asr:
        return UiL10n.tStatic('العصر');
      case Prayer.maghrib:
        return UiL10n.tStatic('المغرب');
      case Prayer.isha:
        return UiL10n.tStatic('العشاء');
      default:
        return '';
    }
  }

  /// Get English name for prayer
  static String getEnglishName(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return 'Fajr';
      case Prayer.sunrise:
        return 'Sunrise';
      case Prayer.dhuhr:
        return 'Dhuhr';
      case Prayer.asr:
        return 'Asr';
      case Prayer.maghrib:
        return 'Maghrib';
      case Prayer.isha:
        return 'Isha';
      default:
        return '';
    }
  }

  /// Get short Arabic name (for compact display)
  static String getShortArabicName(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return UiL10n.tStatic('فجر');
      case Prayer.sunrise:
        return UiL10n.tStatic('شروق');
      case Prayer.dhuhr:
        return UiL10n.tStatic('ظهر');
      case Prayer.asr:
        return UiL10n.tStatic('عصر');
      case Prayer.maghrib:
        return UiL10n.tStatic('مغرب');
      case Prayer.isha:
        return UiL10n.tStatic('عشاء');
      default:
        return '';
    }
  }

  /// Get prayer description in Arabic
  static String getArabicDescription(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return UiL10n.tStatic('صلاة الفجر - من طلوع الفجر إلى شروق الشمس');
      case Prayer.sunrise:
        return UiL10n.tStatic('وقت الشروق - بداية النهار');
      case Prayer.dhuhr:
        return UiL10n.tStatic('صلاة الظهر - من زوال الشمس إلى العصر');
      case Prayer.asr:
        return UiL10n.tStatic('صلاة العصر - من منتصف النهار إلى المغرب');
      case Prayer.maghrib:
        return UiL10n.tStatic('صلاة المغرب - من غروب الشمس إلى العشاء');
      case Prayer.isha:
        return UiL10n.tStatic('صلاة العشاء - من مغيب الشفق إلى منتصف الليل');
      default:
        return '';
    }
  }

  /// Check if prayer is obligatory (فرض)
  static bool isObligatory(Prayer prayer) {
    return prayer != Prayer.sunrise;
  }

  /// Get prayer order number (1-6)
  static int getPrayerOrder(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return 1;
      case Prayer.sunrise:
        return 2;
      case Prayer.dhuhr:
        return 3;
      case Prayer.asr:
        return 4;
      case Prayer.maghrib:
        return 5;
      case Prayer.isha:
        return 6;
      default:
        return 0;
    }
  }
}