import 'package:flutter/material.dart';
import 'subject_screen.dart';
import '../../core/account_type_screen.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مرحبًا صقر 👋'),
        actions: [
    IconButton(
      icon: const Icon(Icons.logout),
      onPressed: () => logout(context),
    ),
  ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 📈 بطاقة التقدم
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'تقدمك العام',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: 0.42, // مؤقت
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '42% – أداء جيد، استمر 👍',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ▶️ زر المتابعة
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('أكمل من حيث توقفت'),
            ),

            const SizedBox(height: 32),

            // 📚 عنوان المواد
            Text(
              'المواد الدراسية',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 16),

            // 🧩 شبكة المواد
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: const [
                _SubjectCard(title: 'رياضيات', icon: Icons.calculate),
                _SubjectCard(title: 'علوم', icon: Icons.science),
                _SubjectCard(title: 'لغة عربية', icon: Icons.menu_book),
                _SubjectCard(title: 'قرآن', icon: Icons.book),
                _SubjectCard(title: 'اسلامية', icon: Icons.book),
                _SubjectCard(title: 'تاريخ', icon: Icons.history_edu),
                 
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 🧩 بطاقة مادة واحدة
class _SubjectCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SubjectCard({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          
          
         Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const SubjectScreen(subjectName: 'رياضيات'),
    ),
     );


          
          // غدًا: الانتقال لصفحة المادة
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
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
