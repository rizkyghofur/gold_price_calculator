class GoldPrice {
  final double basePrice;
  final DateTime timestamp;

  GoldPrice({required this.basePrice, required this.timestamp});

  Map<String, dynamic> toJson() {
    return {'basePrice': basePrice, 'timestamp': timestamp.toIso8601String()};
  }

  factory GoldPrice.fromJson(Map<String, dynamic> json) {
    return GoldPrice(
      basePrice: json['basePrice'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
