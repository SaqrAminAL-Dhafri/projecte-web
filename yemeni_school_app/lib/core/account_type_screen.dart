import 'package:flutter/material.dart';

import '../features/student/student_home_screen.dart';
import '../features/parent/parent_link_student_screen.dart';
import '../features/teacher/teacher_login_screen.dart';
import '../features/student/student_login_screen.dart';

class AccountTypeScreen extends StatelessWidget {
  const AccountTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اختيار نوع الحساب')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _AccountButton(
              label: 'طالب',
              icon: Icons.school,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>  StudentLoginScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _AccountButton(
              label: 'أب',
              icon: Icons.family_restroom,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ParentLinkStudentScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _AccountButton(
              label: 'أستاذ',
              icon: Icons.person_outline,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TeacherLoginScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _AccountButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }
}
