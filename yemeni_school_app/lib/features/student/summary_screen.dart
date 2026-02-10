import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('مساعدة'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👋 رسالة مريحة
            Text(
              'لا تقلق 😊',
              style: theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'اختر الطريقة التي تفضلها لفهم هذه الصفحة:',
              style: theme.textTheme.bodyMedium,
            ),

            const SizedBox(height: 32),

            // 🧠 ملخص مبسّط
            _SummaryOptionCard(
              icon: Icons.lightbulb_outline,
              title: 'ملخص مبسّط',
              description:
                  'شرح الفكرة بأسلوب سهل وبسيط، مناسب للمراجعة السريعة.',
              color: Colors.green,
              onTap: () {
                // لاحقًا: فتح صفحة الشرح المبسّط
              },
            ),

            const SizedBox(height: 16),

            // 📘 شرح مفصّل
            _SummaryOptionCard(
              icon: Icons.menu_book_outlined,
              title: 'شرح مفصّل',
              description:
                  'شرح خطوة بخطوة مع أمثلة، كما يشرحها الأستاذ في الصف.',
              color: Colors.blue,
              onTap: () {
                // لاحقًا: فتح الشرح المفصّل
              },
            ),

            const SizedBox(height: 16),

            // 🤖 شرح بالذكاء الاصطناعي
            _SummaryOptionCard(
              icon: Icons.smart_toy_outlined,
              title: 'شرح بالذكاء الاصطناعي',
              description:
                  'اسأل أي سؤال، واحصل على شرح مخصّص حسب مستواك.',
              color: Colors.deepPurple,
              onTap: () {
                // لاحقًا: فتح شاشة AI
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// بطاقة خيار ملخص
/// =======================================================
class _SummaryOptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const _SummaryOptionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🎨 أيقونة
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                ),
              ),

              const SizedBox(width: 16),

              // 📝 النصوص
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),

              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
