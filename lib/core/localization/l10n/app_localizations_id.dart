// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Kalkulator Emas';

  @override
  String get karatLabel => 'Pilih Karat';

  @override
  String get weightLabel => 'Berat (gram)';

  @override
  String get weightHint => 'Masukkan berat emas';

  @override
  String get weightEmptyError => 'Berat tidak boleh kosong';

  @override
  String get weightInvalidError => 'Berat tidak valid';

  @override
  String get calculationResult => 'Hasil Perhitungan:';

  @override
  String get pricePerGram24K => 'Harga per Gram (24K)';

  @override
  String get pricePerGram22K => 'Harga per Gram (22K)';

  @override
  String get pricePerGram18K => 'Harga per Gram (18K)';

  @override
  String get totalEstimation => 'Total Estimasi Harga';

  @override
  String lastUpdate(String date) {
    return 'Terakhir Update: $date';
  }

  @override
  String get retry => 'Coba Lagi';

  @override
  String get noData => 'Data tidak tersedia';

  @override
  String get refresh => 'Segarkan';

  @override
  String get selectLanguage => 'Ubah Bahasa';
}
