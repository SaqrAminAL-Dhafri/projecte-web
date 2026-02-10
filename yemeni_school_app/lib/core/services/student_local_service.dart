import 'package:hive/hive.dart';

class StudentLocalService {
  static final Box _box = Hive.box('studentBox');

  // حفظ بيانات الطالب
  static void saveStudent({
    required String studentId,
    required String academicId,
    required String fullName,
    required String gradeLevel,
    required String classId,
  }) {
    _box.put('studentId', studentId);
    _box.put('academicId', academicId);
    _box.put('fullName', fullName);
    _box.put('gradeLevel', gradeLevel);
    _box.put('classId', classId);
  }

  // هل يوجد طالب مسجل؟
  static bool hasStudent() {
    return _box.containsKey('studentId');
  }

  // جلب بيانات الطالب
  static Map<String, dynamic> getStudent() {
    return {
      'studentId': _box.get('studentId'),
      'academicId': _box.get('academicId'),
      'fullName': _box.get('fullName'),
      'gradeLevel': _box.get('gradeLevel'),
      'classId': _box.get('classId'),
    };
  }

  // حذف بيانات الطالب (تسجيل خروج)
  static void clearStudent() {
    _box.clear();
  }
}
