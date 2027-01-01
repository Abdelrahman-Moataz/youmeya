import 'dart:io';

/// Reads the optional, git-ignored service account file used for local
/// development only. Never committed: `secrets/` is in .gitignore.
Future<String?> readLocalSheetCredentials() async {
  try {
    final file = File('secrets/sheet_credentials.json');
    if (!await file.exists()) return null;
    return await file.readAsString();
  } catch (_) {
    return null;
  }
}
