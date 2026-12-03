import 'package:flutter/material.dart';
import 'course.dart';
import 'grades_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({Key? key}) : super(key: key);

  @override
  State<Homepage> createState() => _SetupPageState();
}

class _SetupPageState extends State<Homepage> {
  List<String> years = ['1st Year', '2nd Year', '3rd Year'];
  List<String> semesters = ['Fall', 'Spring'];

  String selectedYear = '3rd Year';
  String selectedSemester = 'Spring';
  late Course selectedCourse;

  final TextEditingController _targetController = TextEditingController(text: '75');
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    selectedCourse = getFilteredCourses().first;
  }

  @override
  void dispose() {
    _targetController.dispose();
    super.dispose();
  }

  List<Course> getFilteredCourses() {
    List<Course> list = [];
    for (int i = 0; i < allCourses.length; i++) {
      if (allCourses[i].year == selectedYear &&
          allCourses[i].semester == selectedSemester) {
        list.add(allCourses[i]);
      }
    }
    return list;
  }

  void openGradesPage() {
    double? target = double.tryParse(_targetController.text);
    if (target == null || target < 50 || target > 100) {
      setState(() {
        _errorMessage = 'Please enter a valid target (50 - 100)';
      });
      return;
    }

    // إعادة ضبط العلامات والأوزان الافتراضية قبل فتح الصفحة الثانية
    for (int i = 0; i < selectedCourse.assessments.length; i++) {
      selectedCourse.assessments[i].score = null;
      selectedCourse.assessments[i].weight =
          selectedCourse.assessments[i].defaultWeight;
    }

    setState(() {
      _errorMessage = '';
    });

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GradesPage(
          course: selectedCourse,
          targetAverage: target,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Course> courses = getFilteredCourses();

    return Scaffold(
      appBar: AppBar(
        title: const Text('GradeGoal - Setup'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 15),
            const Text(
              'Select Course Details',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // University بنفس إطار وشكل الـ DropdownMenu من الخارج
            Container(
              width: 280,
              height: 55,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'University: LIU',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),

            // Major بنفس إطار وشكل الـ DropdownMenu من الخارج
            Container(
              width: 280,
              height: 55,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Major: Computer Science',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),

            // اختيار السنة والفصل في صف واحد
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DropdownMenu<String>(
                  width: 135,
                  label: const Text('Year'),
                  initialSelection: selectedYear,
                  onSelected: (val) {
                    setState(() {
                      selectedYear = val!;
                      selectedCourse = getFilteredCourses().first;
                    });
                  },
                  dropdownMenuEntries: years.map((y) {
                    return DropdownMenuEntry(value: y, label: y);
                  }).toList(),
                ),
                const SizedBox(width: 10),
                DropdownMenu<String>(
                  width: 135,
                  label: const Text('Semester'),
                  initialSelection: selectedSemester,
                  onSelected: (val) {
                    setState(() {
                      selectedSemester = val!;
                      selectedCourse = getFilteredCourses().first;
                    });
                  },
                  dropdownMenuEntries: semesters.map((s) {
                    return DropdownMenuEntry(value: s, label: s);
                  }).toList(),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // اختيار المادة
            DropdownMenu<Course>(
              width: 280,
              label: const Text('Course'),
              initialSelection: selectedCourse,
              onSelected: (val) {
                setState(() {
                  selectedCourse = val!;
                });
              },
              dropdownMenuEntries: courses.map((c) {
                return DropdownMenuEntry(value: c, label: c.toString());
              }).toList(),
            ),
            const SizedBox(height: 12),

            // إدخال المعدل المطلوب
            SizedBox(
              width: 280,
              height: 55,
              child: TextField(
                controller: _targetController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Target Average (e.g. 75)',
                ),
              ),
            ),
            const SizedBox(height: 8),

            if (_errorMessage.isNotEmpty)
              Text(
                _errorMessage,
                style: const TextStyle(color: Colors.red, fontSize: 14),
              ),

            const SizedBox(height: 12),

            // زر الانتقال للشاشة الثانية (تمت إزالة كلمة Next)
            ElevatedButton(
              onPressed: openGradesPage,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Enter Grades', style: TextStyle(fontSize: 18)),
                  SizedBox(width: 8),
                  Icon(Icons.navigate_next, size: 28),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}