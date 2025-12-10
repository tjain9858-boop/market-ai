
import 'package:myapp/user_app/markets/data/asset_model.dart';

class MockWatchlistRepository {
  Future<List<Asset>> getWatchlist() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      Asset(symbol: 'AAPL', name: 'Apple Inc.', price: 172.45, change: 1.8),
      Asset(symbol: 'GOOGL', name: 'Alphabet Inc.', price: 2834.12, change: -0.2),
      Asset(symbol: 'TSLA', name: 'Tesla, Inc.', price: 901.76, change: 3.5),
    ];
  }
}
