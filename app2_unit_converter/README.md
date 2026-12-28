# App 2: Smart Unit & CGPA Calculator

A two-tab Flutter utility app for students.

## Features

**Tab 1: Unit Converter**

- Three categories: Temperature (°C, °F, K), Length (m, ft, cm) and Weight (kg, lb, g)
- Live result as you type, plus a swap button
- Validation: empty input, non-numeric input and negative length or weight are rejected

**Tab 2: CGPA Calculator**

- Add courses with a title, credit units and grade (A to F, 5-point scale)
- GPA and total units update as courses are added or removed
- Validation: empty title, empty units and zero units are rejected; units accept digits only

## Concepts used

StatefulWidget, TextEditingController, Form validation, TabBar and TabBarView, SegmentedButton, DropdownButton, AutomaticKeepAliveClientMixin, unit and widget tests.

## Project structure

```
lib/
  main.dart
  models/    course.dart
  screens/   home_screen.dart, converter_tab.dart, cgpa_tab.dart
  utils/     converter.dart, gpa.dart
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

| Unit Converter | CGPA Calculator |
| --- | --- |
| ![Converter](screenshots/converter.png) | ![CGPA](screenshots/cgpa.png) |
