import 'package:flutter/material.dart';

class TeacherStudentReportScreen extends StatelessWidget {
  final String studentName;

  const TeacherStudentReportScreen({
    super.key,
    required this.studentName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('تقرير $studentName'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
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
                          studentName,
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'الصف التاسع',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 📈 التقدم الدراسي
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
                    const Text('نسبة الإنجاز'),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.65,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '65٪ من محتوى المادة',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ⏱️ النشاط الأسبوعي
            Text(
              'النشاط الأسبوعي',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            Card(
              child: ListTile(
                leading: const Icon(Icons.timer_outlined),
                title: const Text('إجمالي وقت المذاكرة'),
                subtitle: const Text('4 ساعات هذا الأسبوع'),
              ),
            ),

            const SizedBox(height: 24),

            // 📅 الانتظام
            Text(
              'الانتظام',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            _DayStatusTile(day: 'السبت', studied: true),
            _DayStatusTile(day: 'الأحد', studied: false),
            _DayStatusTile(day: 'الاثنين', studied: true),
            _DayStatusTile(day: 'الثلاثاء', studied: true),

            const SizedBox(height: 24),

            // 🧠 ملاحظة تعليمية
            Text(
              'ملاحظة تعليمية',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            Card(
              color: theme.colorScheme.primary.withOpacity(0.05),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'الطالب يُظهر تفاعلًا متذبذبًا، '
                  'ويحتاج إلى تشجيع على الانتظام اليومي '
                  'خصوصًا في بداية الأسبوع.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// حالة المذاكرة ليوم واحد
/// =======================================================
class _DayStatusTile extends StatelessWidget {
  final String day;
  final bool studied;

  const _DayStatusTile({
    required this.day,
    required this.studied,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          studied ? Icons.check_circle_outline : Icons.remove_circle_outline,
          color: studied ? Colors.green : Colors.grey,
        ),
        title: Text(day),
        trailing: Text(studied ? 'ذاكر' : 'لم يذاكر'),
      ),
    );
  }
}
