import 'package:hive/hive.dart';

class ReadingStateLocalService {
  static final Box _box = Hive.box('studentBox');

  // مفتاح موحّد لكل كتاب
  static String _key(String bookId) => 'reading_$bookId';

  /// تحديث حالة القراءة
  static void updateReadingState({
    required String bookId,
    required int lastPage,
    List<int>? openedPages,
  }) {
    final data = getReadingState(bookId);

    final updated = {
      'bookId': bookId,
      'lastPage': lastPage,
      'openedPages': openedPages ?? data['openedPages'],
      'lastOpenedAt': DateTime.now().toIso8601String(),
    };

    _box.put(_key(bookId), updated);
  }

  /// إضافة صفحة تم فتحها (بدون تكرار)
  static void addOpenedPage({
    required String bookId,
    required int page,
  }) {
    final data = getReadingState(bookId);
    final List<int> pages =
        List<int>.from(data['openedPages'] as List);

    if (!pages.contains(page)) {
      pages.add(page);
    }

    updateReadingState(
      bookId: bookId,
      lastPage: page,
      openedPages: pages,
    );
  }

  /// جلب حالة القراءة (قيم افتراضية إن لم توجد)
  static Map<String, dynamic> getReadingState(String bookId) {
    return _box.get(_key(bookId)) ??
        {
          'bookId': bookId,
          'lastPage': 1,
          'openedPages': <int>[],
          'lastOpenedAt': null,
        };
  }

  /// حذف حالة قراءة كتاب
  static void clearReadingState(String bookId) {
    _box.delete(_key(bookId));
  }
}
