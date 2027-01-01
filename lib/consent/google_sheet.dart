/// The Google Sheets export needs dart:io, so web builds get a no-op stub.
export 'google_sheet_io.dart' if (dart.library.html) 'google_sheet_web.dart';
