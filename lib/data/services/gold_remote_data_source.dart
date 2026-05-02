import 'package:http/http.dart' as http;
import '../models/gold_model.dart';

abstract class GoldRemoteDataSource {
  Future<GoldModel> getGoldPrice();
}

class GoldRemoteDataSourceImpl implements GoldRemoteDataSource {
  final http.Client client;

  GoldRemoteDataSourceImpl({required this.client});

  @override
  Future<GoldModel> getGoldPrice() async {
    // Mocking API call for now as per PRD "API/mock API"
    // In real app: final response = await client.get(Uri.parse('https://api.gold-price.com/current'));

    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    final mockResponse = {
      "base_price": 1500000,
      "currency": "IDR",
      "timestamp": DateTime.now().toIso8601String(),
    };

    return GoldModel.fromJson(mockResponse);
  }
}
