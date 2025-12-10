
import 'package:myapp/user_app/markets/data/asset_model.dart';

class MockMarketRepository {
  Future<List<Asset>> getMarketData() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Asset(symbol: 'BTC', name: 'Bitcoin', price: 68123.45, change: 1.2),
      Asset(symbol: 'ETH', name: 'Ethereum', price: 3456.78, change: -0.5),
      Asset(symbol: 'SOL', name: 'Solana', price: 150.23, change: 2.5),
      Asset(symbol: 'DOGE', name: 'Dogecoin', price: 0.15, change: 0.1),
    ];
  }
}
