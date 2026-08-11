import 'package:flutter/widgets.dart';

/// Даёт вложенным виджетам доступ к контроллеру прокрутки страницы.
class ScrollScope extends InheritedWidget {
  const ScrollScope({
    required this.controller,
    required super.child,
    super.key,
  });

  final ScrollController controller;

  static ScrollController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ScrollScope>()?.controller;

  @override
  bool updateShouldNotify(ScrollScope oldWidget) =>
      controller != oldWidget.controller;
}

/// Появление содержимого, когда оно доходит до нижней части экрана:
/// лёгкое всплытие вверх с проявлением. Срабатывает один раз.
class Reveal extends StatefulWidget {
  const Reveal({
    required this.child,
    this.delay = Duration.zero,
    this.shift = 28,
    super.key,
  });

  final Widget child;
  final Duration delay;
  final double shift;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  ScrollController? _controller;
  bool _triggered = false;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = ScrollScope.maybeOf(context);
    if (controller != _controller) {
      _controller?.removeListener(_check);
      _controller = controller?..addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _controller?.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (_triggered || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;

    final top = box.localToGlobal(Offset.zero).dy;
    final screenHeight = MediaQuery.sizeOf(context).height;
    if (top > screenHeight * 0.9) return;

    _triggered = true;
    _controller?.removeListener(_check);
    if (widget.delay == Duration.zero) {
      setState(() => _visible = true);
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) setState(() => _visible = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: _visible ? 1 : 0),
      duration: const Duration(milliseconds: 620),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0, 1),
        child: Transform.translate(
          offset: Offset(0, (1 - t) * widget.shift),
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}
