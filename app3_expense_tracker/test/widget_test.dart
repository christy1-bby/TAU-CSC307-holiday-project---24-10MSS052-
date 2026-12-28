import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app3_expense_tracker/main.dart';

Future<void> addExpense(WidgetTester tester, String title, String amount) async {
  await tester.tap(find.byKey(const Key('addFab')));
  await tester.pumpAndSettle();
  await tester.enterText(find.byKey(const Key('titleField')), title);
  await tester.enterText(find.byKey(const Key('amountField')), amount);
  await tester.tap(find.byKey(const Key('saveButton')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the empty state at the start', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('No transactions yet'), findsOneWidget);
  });

  testWidgets('empty form shows validation errors', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byKey(const Key('addFab')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pump();
    expect(find.text('Enter a title'), findsOneWidget);
    expect(find.text('Enter an amount greater than 0'), findsOneWidget);
  });

  testWidgets('adding an expense updates the list and balance', (tester) async {
    await tester.pumpWidget(const MyApp());
    await addExpense(tester, 'Lunch', '1500');
    expect(find.text('Lunch'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('balanceText'))).data,
      '-₦1500.00',
    );
  });

  testWidgets('filtering by Income hides expenses', (tester) async {
    await tester.pumpWidget(const MyApp());
    await addExpense(tester, 'Lunch', '1500');
    await tester.tap(find.text('Income'));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsNothing);
    expect(find.text('No transactions match the filter'), findsOneWidget);
  });

  testWidgets('swipe to delete shows Undo and restores the item',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await addExpense(tester, 'Lunch', '1500');

    await tester.drag(find.text('Lunch'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsNothing);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsOneWidget);
  });
}
