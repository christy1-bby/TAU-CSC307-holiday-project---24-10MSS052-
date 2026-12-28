# App 3: Personal Expense & Budget Tracker

A multi-screen Flutter app for tracking daily income and spending.

## Features

- Home screen with total income, total expenses, remaining balance and a scrollable transaction list
- Add Transaction screen (opened with Navigator.push) with title, amount, Income or Expense, category and a date picker
- Filter by type (All, Income, Expense) and by category
- Swipe a transaction to delete it, with an **Undo** SnackBar
- Form validation for the title and amount

## Concepts used

Multi-screen navigation (Navigator.push and pop with a result), ListView.builder, a Transaction model class, Dismissible, SnackBar with an action, SegmentedButton, showDatePicker, Form validation, widget tests.

## Project structure

```
lib/
  main.dart
  models/    transaction.dart
  screens/   home_screen.dart, add_transaction_screen.dart
  widgets/   summary_card.dart, transaction_tile.dart
  utils/     format.dart
test/        widget_test.dart
```

## Run

```
flutter pub get
flutter run -d chrome
```

## Run the tests

```
flutter test
```

## Screenshots

| Home | Add Transaction |
| --- | --- |
| ![Home](screenshots/home.png) | ![Add](screenshots/add.png) |
