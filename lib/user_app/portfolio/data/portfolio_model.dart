
import 'package:myapp/user_app/markets/data/asset_model.dart';

class Portfolio {
  final List<Asset> holdings;
  final double totalValue;
  final double totalProfitLoss;

  Portfolio({
    required this.holdings,
    required this.totalValue,
    required this.totalProfitLoss,
  });
}
