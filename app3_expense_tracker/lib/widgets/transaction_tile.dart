import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../utils/format.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final t = transaction;
    final color = t.isIncome ? Colors.green : Colors.red;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.15),
        child: Icon(t.isIncome ? Icons.arrow_downward : Icons.arrow_upward,
            color: color),
      ),
      title: Text(t.title),
      subtitle: Text('${t.category} • ${formatDate(t.date)}'),
      trailing: Text(
        '${t.isIncome ? '+' : '-'}${formatMoney(t.amount)}',
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
