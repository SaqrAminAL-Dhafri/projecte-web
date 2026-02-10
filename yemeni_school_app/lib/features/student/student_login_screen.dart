import 'package:flutter/material.dart';
import 'student_home_screen.dart';
import 'package:hive/hive.dart';






class StudentLoginScreen extends StatelessWidget {
   StudentLoginScreen({super.key});
  final TextEditingController _academicIdController =
    TextEditingController();
    String get academicId => _academicIdController.text.trim();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // يمنع مشاكل الكيبورد
      appBar: AppBar(
        title: const Text('دخول الطالب'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  kToolbarHeight,
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 48),

                  // 👋 عنوان ترحيبي
                  Text(
                    'مرحبًا بك 👋',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'أدخل رقمك الأكاديمي للمتابعة إلى حسابك الدراسي.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 40),

                  // 🔢 حقل الرقم الأكاديمي
                  TextField(
                    controller: _academicIdController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'الرقم الأكاديمي',
                      hintText: 'مثال: 202412345',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // 🔘 زر المتابعة
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
  onPressed: () {
    final academicId = _academicIdController.text.trim();

    if (academicId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال الرقم الأكاديمي')),
      );
      return;
    }

    final box = Hive.box('studentBox');

    box.put('studentId', 'uuid-123'); // مؤقت
    box.put('academicId', academicId);
    box.put('fullName', 'محمد أحمد');
    box.put('gradeLevel', 'التاسع');
    box.put('classId', 'class-9A');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const StudentHomeScreen(),
      ),
    );
  },
  child: const Text('متابعة'),
),

                  ),

                  const Spacer(),

                  // ℹ️ ملاحظة
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      'الرقم الأكاديمي يُمنح من الجهة التعليمية.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
