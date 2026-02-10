import 'package:flutter/material.dart';
import 'teacher_class_screen.dart';
import '../../core/account_type_screen.dart';
class TeacherDashboardScreen extends StatelessWidget {
  const TeacherDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة الأستاذ'),
        actions: [
    IconButton(
      icon: const Icon(Icons.logout),
      onPressed: () => logout(context),
    ),
  ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👨‍🏫 بطاقة الأستاذ
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      child: Icon(Icons.school, size: 30),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'اسم الأستاذ',
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'معلم رياضيات • اليمن',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 🏫 الصفوف
            Text(
              'الصفوف الدراسية',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            _ClassTile(
              className: 'الصف التاسع - أ',
              studentsCount: 32,
              activeRate: 0.75,
            ),
            _ClassTile(
              className: 'الصف التاسع - ب',
              studentsCount: 28,
              activeRate: 0.6,
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// بطاقة صف دراسي
/// =======================================================
class _ClassTile extends StatelessWidget {
  final String className;
  final int studentsCount;
  final double activeRate;

  const _ClassTile({
    required this.className,
    required this.studentsCount,
    required this.activeRate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        onTap: () {
          Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const TeacherClassScreen(
        className: 'الصف التاسع - أ',
      ),
    ),
  );// لاحقًا: فتح شاشة الصف
        },
        title: Text(className),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text('عدد الطلاب: $studentsCount'),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: activeRate,
              minHeight: 6,
              borderRadius: BorderRadius.circular(8),
            ),
          ],
        ),
        trailing: Text('${(activeRate * 100).round()}٪'),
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

