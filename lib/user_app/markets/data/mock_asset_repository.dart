
import 'dart:math';
import 'package:myapp/user_app/markets/data/asset_model.dart';

class MockAssetRepository {
  final Random _random = Random();

  final List<Asset> _assets = [
    Asset(symbol: 'BTC', name: 'Bitcoin', price: 68123.45, change: 1.2),
    Asset(symbol: 'ETH', name: 'Ethereum', price: 3456.78, change: -0.5),
    Asset(symbol: 'SOL', name: 'Solana', price: 150.25, change: 2.5),
    Asset(symbol: 'DOGE', name: 'Dogecoin', price: 0.15, change: -3.1),
    Asset(symbol: 'ADA', name: 'Cardano', price: 0.45, change: 0.8),
  ];

  Stream<List<Asset>> getAssetStream() {
    return Stream.periodic(const Duration(seconds: 1), (count) {
      return _assets.map((asset) {
        final newPrice = asset.price * (1 + (_random.nextDouble() - 0.5) * 0.01);
        final newChange = (newPrice - asset.price) / asset.price * 100;
        return Asset(
          symbol: asset.symbol,
          name: asset.name,
          price: newPrice,
          change: newChange,
        );
      }).toList();
    });
  }
}
