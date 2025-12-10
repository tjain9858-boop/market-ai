
import 'package:myapp/user_app/markets/data/asset_model.dart';
import 'package:myapp/user_app/portfolio/data/portfolio_model.dart';

class MockPortfolioRepository {
  Future<Portfolio> getPortfolio() async {
    await Future.delayed(const Duration(seconds: 1));

    final holdings = [
      Asset(symbol: 'BTC', name: 'Bitcoin', price: 68123.45, change: 1.2),
      Asset(symbol: 'ETH', name: 'Ethereum', price: 3456.78, change: -0.5),
    ];

    final totalValue = holdings.fold(0.0, (sum, asset) => sum + asset.price);
    final totalProfitLoss = holdings.fold(0.0, (sum, asset) => sum + asset.change);

    return Portfolio(
      holdings: holdings,
      totalValue: totalValue,
      totalProfitLoss: totalProfitLoss,
    );
  }
}
