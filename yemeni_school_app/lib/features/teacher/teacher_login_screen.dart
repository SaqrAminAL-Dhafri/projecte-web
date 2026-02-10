import 'package:flutter/material.dart';
import 'teacher_dashboard_screen.dart';

class TeacherLoginScreen extends StatelessWidget {
  const TeacherLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ⭐ يمنع مشاكل الكيبورد
      appBar: AppBar(
        title: const Text('تسجيل دخول الأستاذ'),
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

                  // 👋 عنوان
                  Text(
                    'مرحبًا بك 👨‍🏫',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'أدخل بياناتك الوظيفية للوصول إلى لوحة المتابعة.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 40),

                  // 🔢 الرقم الوظيفي
                  TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'الرقم الوظيفي',
                      hintText: 'مثال: 102345',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔒 كلمة المرور
                  TextField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'كلمة المرور',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // 🔘 زر الدخول
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Frontend فقط (لاحقًا تحقق حقيقي)
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TeacherDashboardScreen(),
                          ),
                        );
                      },
                      child: const Text('دخول'),
                    ),
                  ),

                  const Spacer(),

                  // ℹ️ ملاحظة
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      'بيانات الدخول مقدمة من الجهة التعليمية.',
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
