import 'consent.dart';

// Conditional import: dart:io only on native builds, a stub on web.
import 'secret_loader_stub.dart'
    if (dart.library.io) 'secret_loader_io.dart'
    if (dart.library.html) 'secret_loader_web.dart'
    as secret_loader;

/// Optional export of the cart collection to a Google Sheet.
///
/// The service account credentials that used to be hard-coded here were
/// removed from the repository (they had leaked in public git history and the
/// key has been revoked). Supply them at build time instead:
///
///   flutter build web --dart-define=YOUMEYA_SHEET_CREDENTIALS='{"type":...}'
///
/// or, for local development only, drop the JSON in
/// `secrets/sheet_credentials.json` (git-ignored). When neither is present the
/// export is skipped and the app runs normally.
class sheetsFlutter {
  static const String _sheetId = String.fromEnvironment(
    'YOUMEYA_SHEET_ID',
    defaultValue: '12VvDE6_FIjxq2T8x4P3w_u7JjRUQVWXbFKNoHcp-hX8',
  );

  static const String _credentialsFromEnv =
      String.fromEnvironment('YOUMEYA_SHEET_CREDENTIALS');

  static Worksheet? _userSheet;
  static GSheets? _gsheets;

  static bool get isConfigured =>
      _credentialsFromEnv.isNotEmpty || _gsheets != null;

  static Future<String?> _credentials() async {
    if (_credentialsFromEnv.isNotEmpty) return _credentialsFromEnv;
    return secret_loader.readLocalSheetCredentials();
  }

  static Future<void> init({time, date}) async {
    try {
      final credentials = await _credentials();
      if (credentials == null || credentials.trim().isEmpty) {
        // Not configured on this build: nothing to export, nothing to break.
        return;
      }
      _gsheets ??= GSheets(credentials);
      final spreadSheet = await _gsheets!.spreadsheet(_sheetId);
      _userSheet = await _getWorksheet(spreadSheet, title: "title");

      final ordersSnapshot =
          await FirebaseFirestore.instance.collection(cartCollection).get();
      final rows = ordersSnapshot.docs.map((doc) {
        final orderId = doc.id;
        final orderData = doc.data();
        return {
          'orderId': orderId,
          'time': "time",
          'date': "date",
          ...orderData
        };
      }).toList();

      await insert(rows);
    } catch (e) {
      print(e);
    }
  }

  static Future<Worksheet?> _getWorksheet(
      Spreadsheet spreadsheet, {
        required title,
      }) async {
    try {
      return await spreadsheet.addWorksheet(title);
    } catch (e) {
      return spreadsheet.worksheetByTitle(title);
    }
  }

  static Future insert(List<Map<String, dynamic>> rowList) async {
    _userSheet?.values.map.appendRows(rowList);
  }
}
