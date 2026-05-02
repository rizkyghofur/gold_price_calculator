// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Gold Calculator';

  @override
  String get karatLabel => 'Select Karat';

  @override
  String get weightLabel => 'Weight (gram)';

  @override
  String get weightHint => 'Enter gold weight';

  @override
  String get weightEmptyError => 'Weight cannot be empty';

  @override
  String get weightInvalidError => 'Invalid weight';

  @override
  String get calculationResult => 'Calculation Result:';

  @override
  String get pricePerGram24K => 'Price per Gram (24K)';

  @override
  String get pricePerGram22K => 'Price per Gram (22K)';

  @override
  String get pricePerGram18K => 'Price per Gram (18K)';

  @override
  String get totalEstimation => 'Total Estimation Price';

  @override
  String lastUpdate(String date) {
    return 'Last Update: $date';
  }

  @override
  String get retry => 'Retry';

  @override
  String get noData => 'No data available';

  @override
  String get refresh => 'Refresh';

  @override
  String get selectLanguage => 'Select Language';
}
