import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/services/gold_remote_data_source.dart';
import '../../data/local/gold_local_data_source.dart';
import '../../data/repositories/gold_repository.dart';
import '../../providers/gold_provider.dart';
import '../../providers/settings_provider.dart';

class AppProviders {
  static Future<List<SingleChildWidget>> getProviders() async {
    final httpClient = http.Client();
    final sharedPrefs = await SharedPreferences.getInstance();

    final remoteDataSource = GoldRemoteDataSourceImpl(client: httpClient);
    final localDataSource = GoldLocalDataSource(sharedPreferences: sharedPrefs);
    final repository = GoldRepository(
      remoteDataSource: remoteDataSource,
      localDataSource: localDataSource,
    );

    return [
      ChangeNotifierProvider(
        create: (_) => SettingsProvider(sharedPreferences: sharedPrefs),
      ),
      ChangeNotifierProvider(
        create: (_) => GoldProvider(repository: repository),
      ),
    ];
  }
}
