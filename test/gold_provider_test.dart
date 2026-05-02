import 'package:flutter_test/flutter_test.dart';
import 'package:gold_price_calculator/core/models/gold_price.dart';
import 'package:gold_price_calculator/data/repositories/gold_repository.dart';
import 'package:gold_price_calculator/providers/gold_provider.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'gold_provider_test.mocks.dart';

@GenerateMocks([GoldRepository])
void main() {
  late GoldProvider goldProvider;
  late MockGoldRepository mockRepository;

  setUp(() {
    mockRepository = MockGoldRepository();
    goldProvider = GoldProvider(repository: mockRepository);
  });

  test('initial values are correct', () {
    expect(goldProvider.selectedKarat, 24);
    expect(goldProvider.weight, 0.0);
    expect(goldProvider.totalPrice, 0.0);
    expect(goldProvider.isLoading, false);
  });

  test('calculate total price correctly', () async {
    final goldPrice = GoldPrice(basePrice: 1000000, timestamp: DateTime.now());

    when(mockRepository.getGoldPrice()).thenAnswer((_) async => goldPrice);

    await goldProvider.fetchGoldPrice();

    // 24K, 1 gram = 1000000
    goldProvider.updateWeight(1.0);
    expect(goldProvider.totalPrice, 1000000);

    // 18K (18/24 = 0.75), 1 gram = 750000
    goldProvider.updateKarat(18);
    expect(goldProvider.totalPrice, 750000);
  });

  test('handle error during fetch', () async {
    when(mockRepository.getGoldPrice()).thenThrow(Exception('API Error'));

    await goldProvider.fetchGoldPrice();

    expect(goldProvider.error, contains('API Error'));
    expect(goldProvider.isLoading, false);
  });
}
