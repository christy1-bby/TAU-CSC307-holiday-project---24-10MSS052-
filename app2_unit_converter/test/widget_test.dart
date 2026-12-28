import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/main.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:app2_unit_converter/utils/converter.dart';
import 'package:app2_unit_converter/utils/gpa.dart';

void main() {
  group('unit conversion', () {
    test('100 °C is 212 °F', () {
      expect(convert(UnitCategory.temperature, '°C', '°F', 100),
          closeTo(212, 0.001));
    });

    test('1 m is 100 cm', () {
      expect(convert(UnitCategory.length, 'm', 'cm', 1), closeTo(100, 0.0001));
    });

    test('1 kg is about 2.2046 lb', () {
      expect(convert(UnitCategory.weight, 'kg', 'lb', 1), closeTo(2.2046, 0.001));
    });
  });

  group('GPA calculation', () {
    test('all A grades give 5.0', () {
      const courses = [
        Course(title: 'MTH101', units: 3, grade: 'A'),
        Course(title: 'PHY101', units: 2, grade: 'A'),
      ];
      expect(calculateGpa(courses), 5.0);
    });

    test('mixed grades are weighted by units', () {
      const courses = [
        Course(title: 'MTH101', units: 3, grade: 'A'),
        Course(title: 'PHY101', units: 2, grade: 'C'),
      ];
      expect(calculateGpa(courses), closeTo(4.2, 0.0001));
    });

    test('no courses gives 0', () {
      expect(calculateGpa([]), 0);
    });
  });

  group('screens', () {
    testWidgets('converter shows a live result', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.enterText(find.byKey(const Key('valueField')), '100');
      await tester.pump();
      expect(find.text('212 °F'), findsOneWidget);
    });

    testWidgets('negative length is rejected', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.text('Length'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('valueField')), '-5');
      await tester.pump();
      expect(find.text('Value cannot be negative'), findsOneWidget);
    });

    testWidgets('empty course form shows validation errors', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.text('CGPA'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('addCourseButton')));
      await tester.pump();
      expect(find.text('Enter a course title'), findsOneWidget);
      expect(find.text('Enter credit units'), findsOneWidget);
    });

    testWidgets('adding and removing a course updates the GPA', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.text('CGPA'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('courseField')), 'MTH101');
      await tester.enterText(find.byKey(const Key('unitsField')), '3');
      await tester.tap(find.byKey(const Key('addCourseButton')));
      await tester.pumpAndSettle();
      expect(find.text('GPA: 5.00'), findsOneWidget);

      await tester.tap(find.byKey(const Key('delete_0')));
      await tester.pumpAndSettle();
      expect(find.text('Add a course to see your GPA'), findsOneWidget);
    });
  });
}
