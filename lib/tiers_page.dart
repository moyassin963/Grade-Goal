import 'package:flutter/material.dart';
import 'course.dart';

class GradeTier {
  String title;
  double target;

  GradeTier(this.title, this.target);
}

class TiersPage extends StatelessWidget {
  final Course course;

  const TiersPage({Key? key, required this.course}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<GradeTier> tiers = [
      GradeTier(
          'Pass (${course.passingGrade.toStringAsFixed(0)}%)', course.passingGrade),
      GradeTier('Grade C (70%)', 70),
      GradeTier('Grade B (80%)', 80),
      GradeTier('Grade A (90%)', 90),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grade Tiers'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 15),
            Text(
              'Required Scores for ${course.name}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // عرض التقديرات بحجم متناسق في منتصف الصفحة (نفس عرض مربع النتيجة في الشاشة الثانية)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: tiers.length,
                itemBuilder: (context, index) {
                  double? req = course.getRequiredScore(tiers[index].target);
                  Color color = course.getStatusColor(req, tiers[index].target);
                  String status = course.getStatusText(req, tiers[index].target);

                  return Column(
                    children: [
                      Container(
                        width: 315,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.15),
                          border: Border.all(color: color, width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tiers[index].title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  status,
                                  style: TextStyle(fontSize: 13, color: color),
                                ),
                              ],
                            ),
                            Text(
                              req != null ? '${req.toStringAsFixed(1)}%' : 'Done',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  );
                },
              ),
            ),

            // زر الرجوع مع كلمة Back
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.navigate_before, size: 24),
                  SizedBox(width: 4),
                  Text('Back', style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}