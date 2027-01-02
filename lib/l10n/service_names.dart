import 'l10n.dart';

/// The six services on the home screen.
///
/// The English names are the values stored in Firestore and used to match the
/// service elsewhere, so they never change with the language. Only the label
/// the customer reads is translated.
const List<String> serviceKeys = [
  'Normal Cleaning',
  'Deep Cleaning',
  'Dry Cleaning',
  'Dry Cleaning And Iron',
  'Packages And Moves',
  'Furniture Cleaning',
];

/// The translated label for a stored service name.
String localizedServiceName(AppLocalizations t, String? name) {
  switch (name) {
    case 'Normal Cleaning':
      return t.serviceNormalCleaning;
    case 'Deep Cleaning':
      return t.serviceDeepCleaning;
    case 'Dry Cleaning':
      return t.serviceDryCleaning;
    case 'Dry Cleaning And Iron':
      return t.serviceDryCleaningAndIron;
    case 'Packages And Moves':
      return t.servicePackagesAndMoves;
    case 'Furniture Cleaning':
      return t.serviceFurnitureCleaning;
    default:
      return name ?? '';
  }
}
