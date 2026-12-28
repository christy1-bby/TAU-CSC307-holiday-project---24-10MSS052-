import 'package:flutter/material.dart';
import '../utils/format.dart';

class SummaryCard extends StatelessWidget {
  final double income;
  final double expenses;

  const SummaryCard({super.key, required this.income, required this.expenses});

  Widget _figure(BuildContext context, String label, double value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 4),
        Text(
          formatMoney(value),
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(color: color, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final balance = income - expenses;
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Balance', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              formatMoney(balance),
              key: const Key('balanceText'),
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _figure(context, 'Total income', income, Colors.green),
                _figure(context, 'Total expenses', expenses, Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
