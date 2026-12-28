const List<String> transactionCategories = [
  'Food',
  'Transport',
  'Data',
  'Allowance',
  'Other',
];

/// One income or expense entry.
class Transaction {
  final String id;
  final String title;
  final double amount; // always positive
  final bool isIncome;
  final String category;
  final DateTime date;

  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.isIncome,
    required this.category,
    required this.date,
  });
}
