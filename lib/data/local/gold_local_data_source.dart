import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/models/gold_price.dart';

class GoldLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String key = 'cached_gold_price';

  GoldLocalDataSource({required this.sharedPreferences});

  Future<void> cacheGoldPrice(GoldPrice goldPrice) async {
    await sharedPreferences.setString(key, jsonEncode(goldPrice.toJson()));
  }

  Future<GoldPrice?> getLastPrice() async {
    final jsonString = sharedPreferences.getString(key);
    if (jsonString != null) {
      return GoldPrice.fromJson(jsonDecode(jsonString));
    }
    return null;
  }
}
