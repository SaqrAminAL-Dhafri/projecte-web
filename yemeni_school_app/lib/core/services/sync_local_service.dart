import 'package:hive/hive.dart';

class SyncLocalService {
  static final Box _box = Hive.box('studentBox');

  /// هل يوجد أي بيانات غير متزامنة؟
  static bool hasPendingSync() {
    for (final key in _box.keys) {
      if (_box.get(key) is Map &&
          _box.get(key)['isSynced'] == false) {
        return true;
      }
    }
    return false;
  }

  /// جلب كل البيانات غير المتزامنة
  static List<Map<String, dynamic>> getAllPendingSyncData() {
    final List<Map<String, dynamic>> result = [];

    for (final key in _box.keys) {
      final value = _box.get(key);
      if (value is Map && value['isSynced'] == false) {
        result.add(Map<String, dynamic>.from(value));
      }
    }
    return result;
  }

  /// تعليم كل البيانات أنها متزامنة (بعد نجاح الإرسال)
  static void markAllAsSynced() {
    for (final key in _box.keys) {
      final value = _box.get(key);
      if (value is Map && value['isSynced'] == false) {
        value['isSynced'] = true;
        _box.put(key, value);
      }
    }
  }
}
