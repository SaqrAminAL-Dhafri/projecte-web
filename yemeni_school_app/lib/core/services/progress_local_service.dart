import 'package:hive/hive.dart';

class ProgressLocalService {
  static final Box _box = Hive.box('studentBox');

  // مفتاح موحّد لكل كتاب
  static String _key(String bookId) => 'progress_$bookId';

  /// إنشاء أو تحديث التقدم
  static void updateProgress({
    required String bookId,
    int addedMinutes = 0,
    int addedPages = 0,
    int addedInteraction = 0,
  }) {
    final data = getProgress(bookId);

    final updated = {
      'bookId': bookId,
      'totalTimeMinutes': (data['totalTimeMinutes'] as int) + addedMinutes,
      'pagesReadCount': (data['pagesReadCount'] as int) + addedPages,
      'interactionScore': (data['interactionScore'] as int) + addedInteraction,
      'lastActivityAt': DateTime.now().toIso8601String(),
      'isSynced': false, // أي تغيير جديد = غير متزامن
    };

    _box.put(_key(bookId), updated);
  }

  /// جلب التقدم (مع قيم افتراضية)
  static Map<String, dynamic> getProgress(String bookId) {
    return _box.get(_key(bookId)) ??
        {
          'bookId': bookId,
          'totalTimeMinutes': 0,
          'pagesReadCount': 0,
          'interactionScore': 0,
          'lastActivityAt': null,
          'isSynced': true,
        };
  }

  /// تعليم التقدم أنه تمّت مزامنته (لاحقًا مع السيرفر)
  static void markSynced(String bookId) {
    final data = getProgress(bookId);
    data['isSynced'] = true;
    _box.put(_key(bookId), data);
  }

  /// هل يوجد تقدّم غير متزامن؟
  static List<Map<String, dynamic>> getUnsyncedProgress() {
    final results = <Map<String, dynamic>>[];

    for (final key in _box.keys) {
      if (key.toString().startsWith('progress_')) {
        final data = _box.get(key) as Map;
        if (data['isSynced'] == false) {
          results.add(Map<String, dynamic>.from(data));
        }
      }
    }
    return results;
  }

  /// حذف تقدّم كتاب (عند الحاجة)
  static void clearProgress(String bookId) {
    _box.delete(_key(bookId));
  }
}
