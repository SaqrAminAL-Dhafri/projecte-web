import 'package:flutter/material.dart';
import 'book_screen.dart';

class SubjectScreen extends StatefulWidget {
  final String subjectName;

  const SubjectScreen({
    super.key,
    required this.subjectName,
  });

  @override
  State<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends State<SubjectScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  Animation<double>? _titleOpacity;
  Animation<Offset>? _titleSlide;

  Animation<double>? _subtitleOpacity;
  Animation<Offset>? _subtitleSlide;

  Animation<double>? _term1Opacity;
  Animation<Offset>? _term1Slide;

  Animation<double>? _term2Opacity;
  Animation<Offset>? _term2Slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // 🟢 العنوان
    _titleOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.2, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(_titleOpacity!);

    // 🟢 النص
    _subtitleOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 0.35, curve: Curves.easeOut),
    );
    _subtitleSlide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(_subtitleOpacity!);

    // 🟢 الفصل الأول
    _term1Opacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 0.65, curve: Curves.easeOut),
    );
    _term1Slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(_term1Opacity!);

    // 🟢 الفصل الثاني
    _term2Opacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 0.85, curve: Curves.easeOut),
    );
    _term2Slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(_term2Opacity!);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subjectName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👋 العنوان
            FadeTransition(
              opacity: _titleOpacity!,
              child: SlideTransition(
                position: _titleSlide!,
                child: Text(
                  'جاهز نبدأ؟ 😊',
                  style: theme.textTheme.headlineLarge,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // ✍️ النص
            FadeTransition(
              opacity: _subtitleOpacity!,
              child: SlideTransition(
                position: _subtitleSlide!,
                child: Text(
                  'اختر الفصل الدراسي في مادة ${widget.subjectName}، وسنفتح لك الكتاب مباشرة.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),

            const SizedBox(height: 32),

            // 📘 الفصل الأول
            FadeTransition(
              opacity: _term1Opacity!,
              child: SlideTransition(
                position: _term1Slide!,
                child: _TermCard(
                  title: 'الفصل الدراسي الأول',
                  subtitle: 'ابدأ من الأساسيات خطوة بخطوة',
                  icon: Icons.looks_one_rounded,
                  highlight: true,
                  onTap: () {Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const BookScreen(
        subjectName: 'رياضيات',
        termName: 'الفصل الدراسي الأول',
      ),
    ),
  );},
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 📕 الفصل الثاني
            FadeTransition(
              opacity: _term2Opacity!,
              child: SlideTransition(
                position: _term2Slide!,
                child: _TermCard(
                  title: 'الفصل الدراسي الثاني',
                  subtitle: 'تابع الدروس المتقدمة بثقة',
                  icon: Icons.looks_two_rounded,
                  highlight: false,
                  onTap: () {},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// بطاقة الفصل (تحريك ضغط فقط)
/// =======================================================
class _TermCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool highlight;
  final VoidCallback onTap;

  const _TermCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.highlight,
    required this.onTap,
  });

  @override
  State<_TermCard> createState() => _TermCardState();
}

class _TermCardState extends State<_TermCard> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 120),
      child: Card(
        elevation: widget.highlight ? 3 : 1,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTapDown: (_) => setState(() => _scale = 0.97),
          onTapUp: (_) {
            setState(() => _scale = 1.0);
            widget.onTap();
          },
          onTapCancel: () => setState(() => _scale = 1.0),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: primary.withOpacity(
                      widget.highlight ? 0.15 : 0.08,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(widget.icon, color: primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.title,
                          style: theme.textTheme.bodyLarge),
                      const SizedBox(height: 6),
                      Text(widget.subtitle,
                          style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
