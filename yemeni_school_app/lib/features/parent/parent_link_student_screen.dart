import 'package:flutter/material.dart';
import '../parent/parent_dashboard_screen.dart';

class ParentLinkStudentScreen extends StatelessWidget {
  const ParentLinkStudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ⭐ مهم جدًا
      appBar: AppBar(
        title: const Text('متابعة الطالب'),
        actions: [
    IconButton(
      icon: const Icon(Icons.logout),
      onPressed: () => logout(context),
    ),
  ],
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

                  // 👋 عنوان هادئ
                  Text(
                    'مرحبًا بك 👋',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'أدخل الرقم الأكاديمي للطالب لمتابعة تقدمه الدراسي بكل سهولة.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 40),

                  // 🔢 حقل الرقم الأكاديمي
                  TextField(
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
                         Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const ParentDashboardScreen(),
    ),
  );// لاحقًا: الانتقال إلى لوحة المتابعة
                      },
                      child: const Text('متابعة الطالب'),
                    ),
                  ),

                  const Spacer(),

                  // ℹ️ ملاحظة سفلية
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      'يمكنك متابعة أكثر من طالب باستخدام أرقامهم الأكاديمية.',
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
