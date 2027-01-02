import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns the app language.
///
/// The choice made in Profile is saved with [SharedPreferences] so it survives
/// a restart. When nothing has been chosen yet the phone's own language is
/// used, and English is the fallback for every language the app does not
/// translate.
class LocaleController extends GetxController {
  static const String prefsKey = 'app_language';
  static const List<String> supportedCodes = ['en', 'ar'];

  /// Currently active language.
  final Rx<String> languageCode = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    languageCode.value = deviceLanguageCode();
  }

  /// The phone's language when the app supports it, otherwise English.
  static String deviceLanguageCode() {
    for (final locale in PlatformDispatcher.instance.locales) {
      if (supportedCodes.contains(locale.languageCode)) {
        return locale.languageCode;
      }
    }
    return 'en';
  }

  /// Reads the saved choice, falling back to the phone's language.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(prefsKey);
    languageCode.value =
        saved != null && supportedCodes.contains(saved) ? saved : deviceLanguageCode();
  }

  /// Switches language, applies it immediately and remembers it.
  Future<void> change(String code) async {
    if (!supportedCodes.contains(code)) return;
    languageCode.value = code;
    Get.updateLocale(Locale(code));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(prefsKey, code);
  }

  bool get isArabic => languageCode.value == 'ar';
}
