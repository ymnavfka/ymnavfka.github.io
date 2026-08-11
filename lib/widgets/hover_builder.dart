import 'package:flutter/widgets.dart';

/// Небольшой помощник: отдаёт наружу состояние «курсор над виджетом».
class HoverBuilder extends StatefulWidget {
  const HoverBuilder({
    required this.builder,
    this.cursor = SystemMouseCursors.click,
    this.onTap,
    super.key,
  });

  final Widget Function(BuildContext context, bool hovered) builder;
  final MouseCursor cursor;
  final VoidCallback? onTap;

  @override
  State<HoverBuilder> createState() => _HoverBuilderState();
}

class _HoverBuilderState extends State<HoverBuilder> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final child = MouseRegion(
      cursor: widget.onTap == null ? MouseCursor.defer : widget.cursor,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: widget.builder(context, _hovered),
    );

    if (widget.onTap == null) return child;

    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: child,
    );
  }
}
