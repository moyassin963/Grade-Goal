import 'package:flutter/material.dart';
import 'course.dart';
import 'tiers_page.dart';

class GradesPage extends StatefulWidget {
  final Course course;
  final double targetAverage;

  const GradesPage({
    Key? key,
    required this.course,
    required this.targetAverage,
  }) : super(key: key);

  @override
  State<GradesPage> createState() => _GradesPageState();
}

class _GradesPageState extends State<GradesPage> {
  void updateScore(int index, String text) {
    setState(() {
      if (text.trim() == '') {
        widget.course.assessments[index].score = null;
      } else {
        widget.course.assessments[index].score = double.tryParse(text);
      }
    });
  }

  void updateWeight(int index, String text) {
    setState(() {
      if (text.trim() == '') {
        widget.course.assessments[index].weight =
            widget.course.assessments[index].defaultWeight;
      } else {
        double? w = double.tryParse(text);
        if (w != null) {
          widget.course.assessments[index].weight = w;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double? requiredScore = widget.course.getRequiredScore(widget.targetAverage);
    double? passRequired =
    widget.course.getRequiredScore(widget.course.passingGrade);

    Color statusColor =
    widget.course.getStatusColor(requiredScore, widget.targetAverage);
    String statusText =
    widget.course.getStatusText(requiredScore, widget.targetAverage);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grades & Result'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Text(
              widget.course.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Target: ${widget.targetAverage.toStringAsFixed(0)}% | Passing: ${widget.course.passingGrade.toStringAsFixed(0)}%',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 12),

            // عرض صفوف المكونات (Wt + Score)
            for (int i = 0; i < widget.course.assessments.length; i++)
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 80,
                        child: Text(
                          widget.course.assessments[i].name,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        width: 85,
                        height: 45,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Wt',
                          ),
                          onChanged: (val) => updateWeight(i, val),
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 115,
                        height: 45,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Score',
                          ),
                          onChanged: (val) => updateScore(i, val),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),

            const SizedBox(height: 6),

            // صف في المنتصف يضم مربع النتيجة وبجانبه مربع الدرجات المطلوبة لكل تقييم
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. مربع النتيجة الملوّن
                Container(
                  width: 175,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    border: Border.all(color: statusColor, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        requiredScore != null
                            ? 'Target: ${requiredScore.toStringAsFixed(1)}%'
                            : 'Final: ${widget.course.getCurrentTotal().toStringAsFixed(1)}%',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                      if (requiredScore != null)
                        Text(
                          'Score: ${requiredScore < 0 ? 0 : requiredScore.toStringAsFixed(1)} / 100',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        'Status: $statusText',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        passRequired != null
                            ? 'To Pass: ${passRequired < 0 ? 0 : passRequired.toStringAsFixed(1)}%'
                            : 'Pass: ${widget.course.getCurrentTotal() >= widget.course.passingGrade ? "Passed" : "Failed"}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // 2. مربع العلامات المطلوبة في Quiz, Midterm, Project (إن وجد), Final
                Container(
                  width: 165,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.08),
                    border: Border.all(color: Colors.blue, width: 1.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Marks for Target:',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 6),
                      for (int i = 0; i < widget.course.assessments.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 3),
                          child: Text(
                            widget.course.assessments[i].score != null
                                ? '${widget.course.assessments[i].name}: ${((widget.course.assessments[i].score! * widget.course.assessments[i].weight) / 100.0).toStringAsFixed(1)}/${widget.course.assessments[i].weight.toStringAsFixed(0)} (Done)'
                                : '${widget.course.assessments[i].name}: ${(((requiredScore! < 0 ? 0 : requiredScore) * widget.course.assessments[i].weight) / 100.0).toStringAsFixed(1)}/${widget.course.assessments[i].weight.toStringAsFixed(0)} (${(requiredScore < 0 ? 0 : requiredScore).toStringAsFixed(0)}%)',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                              color: widget.course.assessments[i].score != null
                                  ? Colors.green
                                  : Colors.black87,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // زر الانتقال للشاشة الثالثة
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => TiersPage(course: widget.course),
                  ),
                );
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Compare Grade Tiers', style: TextStyle(fontSize: 15)),
                  SizedBox(width: 6),
                  Icon(Icons.navigate_next, size: 24),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // زر الرجوع (Back)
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
          ],
        ),
      ),
    );
  }
}