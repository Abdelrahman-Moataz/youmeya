import 'l10n.dart';

/// Turns a Firebase error code into a message in the app's current language.
///
/// Codes are used instead of Firebase's own English messages so the same
/// failure reads correctly in Arabic and in English.
String authErrorText(AppLocalizations t, String code) {
  switch (code) {
    case 'not-signed-in':
      return t.errorNotSignedIn;
    case 'user-not-found':
      return t.errorNoUser;
    case 'wrong-password':
    case 'invalid-credential':
    case 'invalid-login-credentials':
      return t.errorWrongPassword;
    default:
      return t.errorGeneric;
  }
}
