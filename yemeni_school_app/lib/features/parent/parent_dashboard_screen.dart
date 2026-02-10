import 'package:flutter/material.dart';
import 'parent_student_report_screen.dart';
import 'parent_link_student_screen.dart';
import '../../core/account_type_screen.dart';

class ParentDashboardScreen extends StatelessWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
  title: const Text('متابعة الطالب'),
  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () {
      Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => const ParentLinkStudentScreen(),
  ),
);

    },
  ),
),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 بطاقة الطالب
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      child: Icon(Icons.person, size: 30),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'اسم الطالب',
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'الصف: التاسع • اليمن',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 📈 التقدم
            Text(
              'التقدم الدراسي',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'نسبة الإنجاز',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: 0.65, // مؤقت
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '65٪ من المنهج',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ⏱️ آخر نشاط
            Text(
              'آخر نشاط',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            Card(
              child: ListTile(
                leading: const Icon(Icons.access_time),
                title: const Text('دخل يذاكر اليوم'),
                subtitle: const Text('الساعة 7:30 مساءً'),
              ),
            ),

            const SizedBox(height: 24),

            // 📚 المواد
            Text(
              'المواد الدراسية',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            _SubjectProgressTile(
              subjectName: 'رياضيات',
              progress: 0.7,
            ),
            _SubjectProgressTile(
              subjectName: 'علوم',
              progress: 0.5,
            ),
            _SubjectProgressTile(
              subjectName: 'لغة عربية',
              progress: 0.8,
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// عنصر تقدم مادة واحدة
/// =======================================================
class _SubjectProgressTile extends StatelessWidget {
  final String subjectName;
  final double progress;

  const _SubjectProgressTile({
    required this.subjectName,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ParentStudentReportScreen(
                subjectName: subjectName,
              ),
            ),
          );
        },
        title: Text(subjectName),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        trailing: Text('${(progress * 100).round()}٪'),
      ),
    );
  }
}
void logout(BuildContext context) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (_) => const AccountTypeScreen(),
    ),
    (route) => false,
  );
}
