
import 'package:flutter/material.dart';
import 'package:myapp/user_app/markets/data/mock_market_repository.dart';
import 'package:myapp/user_app/markets/widgets/asset_card.dart';

class MarketsPage extends StatelessWidget {
  const MarketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final marketRepository = MockMarketRepository();

    return Scaffold(
      body: FutureBuilder(
        future: marketRepository.getMarketData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final marketData = snapshot.data!;
          return ListView.builder(
            itemCount: marketData.length,
            itemBuilder: (context, index) {
              final asset = marketData[index];
              return AssetCard(asset: asset);
            },
          );
        },
      ),
    );
  }
}
