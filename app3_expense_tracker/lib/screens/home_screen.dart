import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

enum TypeFilter { all, income, expense }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _transactions = [];
  TypeFilter _typeFilter = TypeFilter.all;
  String _categoryFilter = 'All';

  double get _totalIncome => _transactions
      .where((t) => t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get _totalExpenses => _transactions
      .where((t) => !t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  /// Transactions after the type and category filters, newest first.
  List<Transaction> get _visible {
    final list = _transactions.where((t) {
      final typeOk = _typeFilter == TypeFilter.all ||
          (_typeFilter == TypeFilter.income) == t.isIncome;
      final categoryOk =
          _categoryFilter == 'All' || t.category == _categoryFilter;
      return typeOk && categoryOk;
    }).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  Future<void> _openAddScreen() async {
    final result = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (result != null) {
      setState(() => _transactions.add(result));
    }
  }

  void _deleteTransaction(Transaction t) {
    final index = _transactions.indexOf(t);
    setState(() => _transactions.remove(t));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${t.title} deleted'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              setState(() {
                final position =
                    index > _transactions.length ? _transactions.length : index;
                _transactions.insert(position, t);
              });
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Tracker'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            SummaryCard(income: _totalIncome, expenses: _totalExpenses),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SegmentedButton<TypeFilter>(
                    segments: const [
                      ButtonSegment(value: TypeFilter.all, label: Text('All')),
                      ButtonSegment(
                          value: TypeFilter.income, label: Text('Income')),
                      ButtonSegment(
                          value: TypeFilter.expense, label: Text('Expense')),
                    ],
                    selected: {_typeFilter},
                    onSelectionChanged: (s) =>
                        setState(() => _typeFilter = s.first),
                  ),
                  Row(
                    children: [
                      const Text('Category: '),
                      DropdownButton<String>(
                        value: _categoryFilter,
                        items: ['All', ...transactionCategories]
                            .map((c) =>
                                DropdownMenuItem(value: c, child: Text(c)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _categoryFilter = v);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: visible.isEmpty
                  ? Center(
                      child: Text(_transactions.isEmpty
                          ? 'No transactions yet'
                          : 'No transactions match the filter'),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: visible.length,
                      itemBuilder: (context, index) {
                        final t = visible[index];
                        return Dismissible(
                          key: ValueKey(t.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child:
                                const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (_) => _deleteTransaction(t),
                          child: TransactionTile(transaction: t),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('addFab'),
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
    );
  }
}
