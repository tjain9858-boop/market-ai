
import 'package:flutter/material.dart';
import 'package:myapp/user_app/portfolio/data/mock_portfolio_repository.dart';
import 'package:myapp/user_app/portfolio/data/portfolio_model.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  late Future<Portfolio> _portfolioFuture;

  @override
  void initState() {
    super.initState();
    _portfolioFuture = MockPortfolioRepository().getPortfolio();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Portfolio>(
      future: _portfolioFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final portfolio = snapshot.data!;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Portfolio Value',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
              ),
              Text(
                '\$${portfolio.totalValue.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    'Total P/L: ',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey),
                  ),
                  Text(
                    '\$${portfolio.totalProfitLoss.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: portfolio.totalProfitLoss >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Holdings',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: portfolio.holdings.length,
                  itemBuilder: (context, index) {
                    final asset = portfolio.holdings[index];
                    return ListTile(
                      leading: CircleAvatar(child: Text(asset.symbol[0])),
                      title: Text(asset.name, style: const TextStyle(color: Colors.white)),
                      subtitle: Text(asset.symbol, style: const TextStyle(color: Colors.grey)),
                      trailing: Text(
                        '\$${asset.price.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
