import '../models/course.dart';

/// 5-point grading scale.
const Map<String, int> gradePoints = {
  'A': 5,
  'B': 4,
  'C': 3,
  'D': 2,
  'E': 1,
  'F': 0,
};

/// GPA = total quality points / total credit units.
double calculateGpa(List<Course> courses) {
  final totalUnits = courses.fold<int>(0, (sum, c) => sum + c.units);
  if (totalUnits == 0) return 0;
  final points =
      courses.fold<int>(0, (sum, c) => sum + c.units * gradePoints[c.grade]!);
  return points / totalUnits;
}

int totalUnits(List<Course> courses) =>
    courses.fold<int>(0, (sum, c) => sum + c.units);
