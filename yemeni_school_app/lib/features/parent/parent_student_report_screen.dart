import 'package:flutter/material.dart';

class ParentStudentReportScreen extends StatelessWidget {
  final String subjectName;

  const ParentStudentReportScreen({
    super.key,
    required this.subjectName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('تقرير $subjectName'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 📈 ملخص التقدم
            Text(
              'ملخص التقدم',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('نسبة الإنجاز'),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.7,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '70٪ من محتوى المادة',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ⏱️ وقت المذاكرة
            Text(
              'وقت المذاكرة',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            Card(
              child: ListTile(
                leading: const Icon(Icons.timer_outlined),
                title: const Text('إجمالي الوقت'),
                subtitle: const Text('6 ساعات هذا الأسبوع'),
              ),
            ),

            const SizedBox(height: 24),

            // 📅 نشاط الأيام
            Text(
              'نشاط الأيام',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            _DayActivityTile(
              day: 'السبت',
              status: 'ذاكر',
            ),
            _DayActivityTile(
              day: 'الأحد',
              status: 'لم يذاكر',
            ),
            _DayActivityTile(
              day: 'الاثنين',
              status: 'ذاكر',
            ),
            _DayActivityTile(
              day: 'الثلاثاء',
              status: 'ذاكر',
            ),

            const SizedBox(height: 24),

            // 🧠 ملاحظة سلوكية
            Text(
              'ملاحظة',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            Card(
              color: theme.colorScheme.primary.withOpacity(0.05),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'الطالب منتظم في المذاكرة خلال الأيام الأخيرة، '
                  'ويُظهر تحسنًا تدريجيًا في التقدم.',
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
/// نشاط يوم واحد
/// =======================================================
class _DayActivityTile extends StatelessWidget {
  final String day;
  final String status;

  const _DayActivityTile({
    required this.day,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final isStudied = status == 'ذاكر';

    return Card(
      child: ListTile(
        leading: Icon(
          isStudied ? Icons.check_circle_outline : Icons.remove_circle_outline,
          color: isStudied ? Colors.green : Colors.grey,
        ),
        title: Text(day),
        trailing: Text(status),
      ),
    );
  }
}
