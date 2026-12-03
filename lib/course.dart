import 'package:flutter/material.dart';

class Assessment {
  String name;
  double weight;
  double defaultWeight;
  double? score; // null إذا لم تُدخل العلامة بعد

  Assessment(this.name, this.weight, {this.score}) : defaultWeight = weight;
}

class Course {
  String year;
  String semester;
  String name;
  double passingGrade;
  List<Assessment> assessments;

  Course({
    required this.year,
    required this.semester,
    required this.name,
    required this.passingGrade,
    required this.assessments,
  });

  // تُستخدم لعرض اسم المادة داخل القائمة المنسدلة (مثل Week 6)
  @override
  String toString() {
    return '$name (Pass: ${passingGrade.toStringAsFixed(0)}%)';
  }

  // حساب العلامة المطلوبة (من 100) في التقييمات المتبقية
  double? getRequiredScore(double targetAverage) {
    double earned = 0;
    double remainingWeight = 0;

    for (int i = 0; i < assessments.length; i++) {
      if (assessments[i].score != null) {
        earned += (assessments[i].score! * assessments[i].weight) / 100.0;
      } else {
        remainingWeight += assessments[i].weight;
      }
    }

    if (remainingWeight == 0) {
      return null; // كل العلامات تم إدخالها
    }

    double needed = targetAverage - earned;
    return (needed / remainingWeight) * 100.0;
  }

  // حساب النقاط الفعلية المطلوبة من وزن التقييمات المتبقية
  double getNeededPoints(double targetAverage) {
    double earned = getCurrentTotal();
    double needed = targetAverage - earned;
    return needed < 0 ? 0 : needed;
  }

  // حساب مجموع الأوزان المتبقية
  double getRemainingWeight() {
    double remainingWeight = 0;
    for (int i = 0; i < assessments.length; i++) {
      if (assessments[i].score == null) {
        remainingWeight += assessments[i].weight;
      }
    }
    return remainingWeight;
  }

  // جلب أسماء التقييمات المتبقية (مثل Final أو Project, Final)
  String getRemainingNames() {
    List<String> names = [];
    for (int i = 0; i < assessments.length; i++) {
      if (assessments[i].score == null) {
        names.add(assessments[i].name);
      }
    }
    return names.join(', ');
  }

  // حساب المعدل الحالي المحصل
  double getCurrentTotal() {
    double earned = 0;
    for (int i = 0; i < assessments.length; i++) {
      if (assessments[i].score != null) {
        earned += (assessments[i].score! * assessments[i].weight) / 100.0;
      }
    }
    return earned;
  }

  // تحديد اللون المناسب (أخضر، أصفر، أحمر)
  Color getStatusColor(double? requiredScore, double targetAverage) {
    if (requiredScore == null) {
      return getCurrentTotal() >= targetAverage ? Colors.green : Colors.red;
    }
    if (requiredScore <= 75) {
      return Colors.green;
    } else if (requiredScore <= 100) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // تحديد رسالة الحالة
  String getStatusText(double? requiredScore, double targetAverage) {
    if (requiredScore == null) {
      return getCurrentTotal() >= targetAverage
          ? 'Goal Reached!'
          : 'Target Missed';
    }
    if (requiredScore <= 0) {
      return 'On Track (Already Secured)';
    } else if (requiredScore <= 75) {
      return 'On Track';
    } else if (requiredScore <= 100) {
      return 'Needs Effort';
    } else {
      return 'Goal Unreachable (> 100%)';
    }
  }
}

// مواد LIU - Computer Science (السنة 1 و 2 بدون Project، السنة 3 مع Project)
List<Course> allCourses = [
  // ==================== 1st Year (بدون Project) ====================
  Course(
    year: '1st Year',
    semester: 'Fall',
    name: 'CSCI200 - Introduction to Computers',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),
  Course(
    year: '1st Year',
    semester: 'Fall',
    name: 'CSCI205 - Computer Science Overview',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),
  Course(
    year: '1st Year',
    semester: 'Spring',
    name: 'CSCI250 - Introduction to Programming',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),
  Course(
    year: '1st Year',
    semester: 'Spring',
    name: 'MATH260 - Discrete Mathematics',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),

  // ==================== 2nd Year (بدون Project) ====================
  Course(
    year: '2nd Year',
    semester: 'Fall',
    name: 'CSCI300 - Intermediate Programming',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),
  Course(
    year: '2nd Year',
    semester: 'Fall',
    name: 'CSCI335 - Database Systems',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),
  Course(
    year: '2nd Year',
    semester: 'Spring',
    name: 'CSCI378 - Data Structures & Algorithms',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),
  Course(
    year: '2nd Year',
    semester: 'Spring',
    name: 'CSCI380 - Software Engineering',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 20),
      Assessment('Midterm', 30),
      Assessment('Final', 50),
    ],
  ),

  // ==================== 3rd Year (مع Project) ====================
  Course(
    year: '3rd Year',
    semester: 'Fall',
    name: 'CSCI430 - Operating Systems',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 10),
      Assessment('Midterm', 25),
      Assessment('Project', 25),
      Assessment('Final', 40),
    ],
  ),
  Course(
    year: '3rd Year',
    semester: 'Fall',
    name: 'CSCI441 - Machine Learning',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 10),
      Assessment('Midterm', 25),
      Assessment('Project', 25),
      Assessment('Final', 40),
    ],
  ),
  Course(
    year: '3rd Year',
    semester: 'Spring',
    name: 'CSCI410 - Mobile Application',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 10),
      Assessment('Midterm', 25),
      Assessment('Project', 25),
      Assessment('Final', 40),
    ],
  ),
  Course(
    year: '3rd Year',
    semester: 'Spring',
    name: 'CSCI475 - Artificial Intelligence',
    passingGrade: 60,
    assessments: [
      Assessment('Quiz', 10),
      Assessment('Midterm', 25),
      Assessment('Project', 25),
      Assessment('Final', 40),
    ],
  ),
];