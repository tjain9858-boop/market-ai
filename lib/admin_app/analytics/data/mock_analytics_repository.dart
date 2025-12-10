
import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MockAnalyticsRepository {
  Future<Map<String, List<FlSpot>>> getChartData() async {
    await Future.delayed(const Duration(seconds: 1));

    final random = Random();

    final userRegistrations = List.generate(30, (index) {
      return FlSpot(index.toDouble(), random.nextDouble() * 100);
    });

    final tradingVolume = List.generate(30, (index) {
      return FlSpot(index.toDouble(), random.nextDouble() * 1000);
    });

    final revenue = List.generate(30, (index) {
      return FlSpot(index.toDouble(), random.nextDouble() * 500);
    });

    return {
      'userRegistrations': userRegistrations,
      'tradingVolume': tradingVolume,
      'revenue': revenue,
    };
  }
}
