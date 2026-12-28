import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/course.dart';
import '../utils/gpa.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _unitsController = TextEditingController();
  String _grade = 'A';
  final List<Course> _courses = [];

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _titleController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(Course(
        title: _titleController.text.trim(),
        units: int.parse(_unitsController.text.trim()),
        grade: _grade,
      ));
      _titleController.clear();
      _unitsController.clear();
    });
  }

  void _removeCourse(int index) {
    setState(() => _courses.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Add all your courses from every semester to get your overall result.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  key: const Key('courseField'),
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Course code or title',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Enter a course title'
                      : null,
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        key: const Key('unitsField'),
                        controller: _unitsController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: const InputDecoration(
                          labelText: 'Credit units',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          final text = value?.trim() ?? '';
                          if (text.isEmpty) return 'Enter credit units';
                          final units = int.tryParse(text);
                          if (units == null) return 'Enter a whole number';
                          if (units <= 0) return 'Units must be above 0';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Grade',
                          border: OutlineInputBorder(),
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _grade,
                            isExpanded: true,
                            items: gradePoints.keys
                                .map((g) =>
                                    DropdownMenuItem(value: g, child: Text(g)))
                                .toList(),
                            onChanged: (v) {
                              if (v != null) setState(() => _grade = v);
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    key: const Key('addCourseButton'),
                    onPressed: _addCourse,
                    icon: const Icon(Icons.add),
                    label: const Text('Add course'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_courses.isEmpty)
            const Center(child: Text('Add a course to see your GPA'))
          else ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'GPA: ${calculateGpa(_courses).toStringAsFixed(2)}',
                      key: const Key('gpaText'),
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text('Total units: ${totalUnits(_courses)}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text('Courses (${_courses.length})',
                style: theme.textTheme.titleMedium),
            for (var i = 0; i < _courses.length; i++)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(child: Text(_courses[i].grade)),
                title: Text(_courses[i].title),
                subtitle: Text('${_courses[i].units} credit unit(s)'),
                trailing: IconButton(
                  key: Key('delete_$i'),
                  tooltip: 'Remove',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _removeCourse(i),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
