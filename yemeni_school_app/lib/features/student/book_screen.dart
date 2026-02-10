import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// عدّل الـ IP حسب جهازك
const String backendBaseUrl = 'http://192.168.0.137:8000';

/// أوضاع العرض
enum ViewMode {
  book,
  summary1,
  summary2,
  summary3,
  ai,
}

class BookScreen extends StatefulWidget {
  final String subjectName;
  final String termName;

  const BookScreen({
    super.key,
    required this.subjectName,
    required this.termName,
  });

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  ViewMode _currentMode = ViewMode.book;

  /// 🔑 WebView واحد فقط
  WebViewController? _controller;

  int _currentPage = 1;
  final int totalPages = 192; // عدّل حسب الكتاب

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFFFFFFF))
      ..loadRequest(Uri.parse(_pageUrl(_currentPage)));
  }

  String _pageUrl(int page) {
    return '$backendBaseUrl/book-pages/$page/';
  }

  void _goToNextPage() {
    if (_currentPage < totalPages) {
      setState(() => _currentPage++);
      _controller!.loadRequest(Uri.parse(_pageUrl(_currentPage)));
    }
  }

  void _goToPreviousPage() {
    if (_currentPage > 1) {
      setState(() => _currentPage--);
      _controller!.loadRequest(Uri.parse(_pageUrl(_currentPage)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.subjectName} • ${widget.termName}'),
      ),
      body: Column(
        children: [
          /// زر الرجوع من المساعدة
          if (_currentMode != ViewMode.book)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    _currentMode = ViewMode.book;
                  });
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('العودة إلى الكتاب'),
              ),
            ),

          /// المحتوى
          Expanded(child: _buildContent()),

          /// شريط التنقّل السفلي
          if (_currentMode == ViewMode.book) _buildNavigationBar(),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_currentMode) {
      case ViewMode.book:
        return _buildBookContent();
      case ViewMode.summary1:
        return _buildSummary('ملخص 1');
      case ViewMode.summary2:
        return _buildSummary('ملخص 2');
      case ViewMode.summary3:
        return _buildSummary('ملخص 3');
      case ViewMode.ai:
        return _buildSummary('الذكاء الاصطناعي');
    }
  }

  /// ===============================
  /// عرض الكتاب (WebView واحد)
  /// ===============================
  Widget _buildBookContent() {
    if (_controller == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: WebViewWidget(controller: _controller!),
    );
  }

  /// ===============================
  /// شريط التنقّل السفلي (PDF-like)
  /// ===============================
  Widget _buildNavigationBar() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6),
          ],
        ),
        child: Row(
          children: [
            /// ⬅️ السابق
            IconButton(
              onPressed: _currentPage > 1 ? _goToPreviousPage : null,
              icon: const Icon(Icons.chevron_left),
            ),

            /// 📄 رقم الصفحة
            Expanded(
              child: Center(
                child: Text(
                  'صفحة $_currentPage  من $totalPages',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),

            /// 🆘 المساعدة
            IconButton(
              onPressed: _showHelpOptions,
              icon: const Icon(Icons.help_outline),
              tooltip: 'مساعدة',
            ),

            /// ➡️ التالي
            IconButton(
              onPressed:
                  _currentPage < totalPages ? _goToNextPage : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }

  /// ===============================
  /// المساعدة
  /// ===============================
  void _showHelpOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        final theme = Theme.of(context);
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _HelpOption('ملخص 1', () => _selectMode(ViewMode.summary1)),
              _HelpOption('ملخص 2', () => _selectMode(ViewMode.summary2)),
              _HelpOption('ملخص 3', () => _selectMode(ViewMode.summary3)),
              _HelpOption(
                'AI',
                () => _selectMode(ViewMode.ai),
                icon: Icons.smart_toy_outlined,
              ),
            ],
          ),
        );
      },
    );
  }

  void _selectMode(ViewMode mode) {
    Navigator.pop(context);
    setState(() {
      _currentMode = mode;
    });
  }

  Widget _buildSummary(String title) {
    return Center(
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}

/// =======================================================
/// زر المساعدة
/// =======================================================
class _HelpOption extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  const _HelpOption(
    this.label,
    this.onTap, {
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Icon(icon, size: 20, color: theme.colorScheme.primary),
            if (icon != null) const SizedBox(height: 4),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
