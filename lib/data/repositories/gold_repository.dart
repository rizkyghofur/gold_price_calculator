import '../../core/models/gold_price.dart';
import '../local/gold_local_data_source.dart';
import '../services/gold_remote_data_source.dart';

class GoldRepository {
  final GoldRemoteDataSource remoteDataSource;
  final GoldLocalDataSource localDataSource;

  GoldRepository({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  Future<GoldPrice> getGoldPrice() async {
    try {
      final remotePrice = await remoteDataSource.getGoldPrice();
      await localDataSource.cacheGoldPrice(remotePrice);
      return remotePrice;
    } catch (e) {
      final localPrice = await localDataSource.getLastPrice();
      if (localPrice != null) {
        return localPrice;
      }
      rethrow;
    }
  }
}
