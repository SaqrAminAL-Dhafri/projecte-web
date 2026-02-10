import 'package:flutter/material.dart';
// لاحقًا: استيراد تقرير الطالب
// import 'teacher_student_report_screen.dart';
import 'teacher_student_report_screen.dart';

class TeacherClassScreen extends StatelessWidget {
  final String className;

  const TeacherClassScreen({
    super.key,
    required this.className,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(className),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _StudentTile(
            name: 'أحمد محمد',
            status: StudentStatus.active,
            lastActivity: 'ذاكر اليوم',
            progress: 0.8,
          ),
          _StudentTile(
            name: 'سارة علي',
            status: StudentStatus.medium,
            lastActivity: 'ذاكر أمس',
            progress: 0.55,
          ),
          _StudentTile(
            name: 'محمد حسن',
            status: StudentStatus.needsAttention,
            lastActivity: 'لم يذاكر منذ 3 أيام',
            progress: 0.3,
          ),
          _StudentTile(
            name: 'فاطمة عمر',
            status: StudentStatus.active,
            lastActivity: 'ذاكر اليوم',
            progress: 0.75,
          ),
        ],
      ),
    );
  }
}

/// =======================================================
/// حالات الطالب
/// =======================================================
enum StudentStatus {
  active,
  medium,
  needsAttention,
}

/// =======================================================
/// عنصر طالب داخل الصف
/// =======================================================
class _StudentTile extends StatelessWidget {
  final String name;
  final StudentStatus status;
  final String lastActivity;
  final double progress;

  const _StudentTile({
    required this.name,
    required this.status,
    required this.lastActivity,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (status) {
      case StudentStatus.active:
        statusColor = Colors.green;
        statusText = 'نشط';
        statusIcon = Icons.check_circle_outline;
        break;
      case StudentStatus.medium:
        statusColor = Colors.orange;
        statusText = 'متوسط';
        statusIcon = Icons.timelapse;
        break;
      case StudentStatus.needsAttention:
        statusColor = Colors.red;
        statusText = 'يحتاج متابعة';
        statusIcon = Icons.warning_amber_outlined;
        break;
    }

    return Card(
      child: ListTile(
        onTap: () {
          // لاحقًا: الانتقال إلى تقرير الطالب
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (_) => TeacherStudentReportScreen(studentName: name),
          //   ),
          // );
          Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => TeacherStudentReportScreen(
        studentName: name,
      ),
    ),
  );
        },
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.15),
          child: Icon(statusIcon, color: statusColor),
        ),
        title: Text(name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text(lastActivity),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              borderRadius: BorderRadius.circular(8),
            ),
          ],
        ),
        trailing: Text(
          statusText,
          style: TextStyle(color: statusColor),
        ),
      ),
    );
  }
}
