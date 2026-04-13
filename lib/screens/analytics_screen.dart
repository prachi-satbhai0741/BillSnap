import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/bill_provider.dart';
import '../models/bill_model.dart';
import 'package:intl/intl.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final billsAsyncValue = ref.watch(billListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
      ),
      body: billsAsyncValue.when(
        data: (bills) {
          if (bills.isEmpty) {
            return const Center(child: Text('No data. Add bills to see analytics.'));
          }

          final totalSpentAllTime = bills.fold(0.0, (sum, bill) => sum + bill.amount);
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Summary Card
                Card(
                  color: theme.colorScheme.primaryContainer,
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 24),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Text(
                          'Total Logged Spending',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          NumberFormat.currency(symbol: '\$').format(totalSpentAllTime),
                          style: theme.textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Text(
                  'Spending by Category',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),

                // Spending by Category Pie Chart
                SizedBox(
                  height: 300,
                  child: _buildCategoryPieChart(bills, theme),
                ),

                const SizedBox(height: 32),
                
                Text(
                  'Top Categories',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildCategoryList(bills, theme),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildCategoryPieChart(List<Bill> bills, ThemeData theme) {
    // Aggregate by category
    final categoryTotals = <String, double>{};
    for (final bill in bills) {
      categoryTotals[bill.category] = (categoryTotals[bill.category] ?? 0.0) + bill.amount;
    }

    final total = categoryTotals.values.fold(0.0, (a, b) => a + b);

    // List of colors for categories
    final colors = [
      theme.colorScheme.primary,
      theme.colorScheme.secondary,
      theme.colorScheme.tertiary,
      Colors.orange,
      Colors.teal,
      Colors.pink,
      Colors.blueGrey,
    ];

    int colorIndex = 0;
    final sections = categoryTotals.entries.map((entry) {
      final percentage = (entry.value / total) * 100;
      final color = colors[colorIndex % colors.length];
      colorIndex++;

      return PieChartSectionData(
        color: color,
        value: entry.value,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 60,
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 50,
        sections: sections,
      ),
    );
  }

  Widget _buildCategoryList(List<Bill> bills, ThemeData theme) {
    final categoryTotals = <String, double>{};
    for (final bill in bills) {
      categoryTotals[bill.category] = (categoryTotals[bill.category] ?? 0.0) + bill.amount;
    }

    // Sort by amount descending
    final sortedEntries = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    // Colors mapping (should normally match pie chart exactly via a dedicated palette logic)
    final colors = [
      theme.colorScheme.primary,
      theme.colorScheme.secondary,
      theme.colorScheme.tertiary,
      Colors.orange,
      Colors.teal,
      Colors.pink,
      Colors.blueGrey,
    ];

    return Column(
      children: List.generate(sortedEntries.length, (index) {
        final entry = sortedEntries[index];
        final color = colors[index % colors.length];
        return ListTile(
          leading: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
          title: Text(entry.key, style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: Text(
            NumberFormat.currency(symbol: '\$').format(entry.value),
            style: theme.textTheme.titleMedium,
          ),
        );
      }),
    );
  }
}
