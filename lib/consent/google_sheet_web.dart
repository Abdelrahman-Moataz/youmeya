/// Web build: the Google Sheets export is not supported, so this is a no-op
/// with the same surface as the native implementation.
class sheetsFlutter {
  static bool get isConfigured => false;

  static Future<void> init({time, date}) async {}

  static Future<void> insert(List<Map<String, dynamic>> rowList) async {}
}
