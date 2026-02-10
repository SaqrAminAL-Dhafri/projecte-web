import 'package:flutter/material.dart';

class AcademicIdScreen extends StatelessWidget {
  const AcademicIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('الدخول'),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),

              // 🌿 أيقونة دافئة
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.badge_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              const SizedBox(height: 32),

              // 🌸 عنوان دافئ
              Text(
                'مرحبًا بك 👋',
                style: Theme.of(context).textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              // 🌿 نص مريح نفسيًا
              Text(
                'أدخل رقمك الأكاديمي للمتابعة\nنحن معك خطوة بخطوة',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // 🧾 حقل الإدخال
              TextField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'الرقم الأكاديمي',
                  hintText: 'مثال: YEM-9A-45821',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 🔘 زر دافئ
              ElevatedButton(
                onPressed: () {},
                child: const Text('متابعة'),
              ),

              const SizedBox(height: 16),

              // 🕊️ طمأنة نفسية
              Text(
                'سيتم استخدام الرقم مرة واحدة فقط',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.grey),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
