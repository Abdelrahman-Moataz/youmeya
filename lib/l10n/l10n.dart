import 'package:flutter/widgets.dart';

import 'gen/app_localizations.dart';

export 'gen/app_localizations.dart';

/// Shorthand for the generated [AppLocalizations] object.
///
/// Every screen gets its text from here, so a new string is added once in
/// `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` and then used as
/// `context.l10n.myNewString`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
