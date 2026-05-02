import '../../core/models/gold_price.dart';

class GoldModel extends GoldPrice {
  GoldModel({required super.basePrice, required super.timestamp});

  factory GoldModel.fromJson(Map<String, dynamic> json) {
    return GoldModel(
      basePrice: (json['base_price'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {'base_price': basePrice, 'timestamp': timestamp.toIso8601String()};
  }
}
