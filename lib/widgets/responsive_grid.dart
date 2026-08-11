import 'package:flutter/widgets.dart';

/// Сетка из карточек: раскладывает элементы по рядам, растягивая их
/// на равную высоту внутри ряда. Число колонок зависит от ширины экрана.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    required this.children,
    required this.columns,
    this.spacing = 16,
    this.runSpacing = 16,
    super.key,
  });

  final List<Widget> children;
  final int columns;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    final rows = <List<Widget>>[];
    for (var i = 0; i < children.length; i += columns) {
      rows.add(children.sublist(i, (i + columns).clamp(0, children.length)));
    }

    return Column(
      children: [
        for (final (index, row) in rows.indexed)
          Padding(
            padding: EdgeInsets.only(
              bottom: index == rows.length - 1 ? 0 : runSpacing,
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var column = 0; column < columns; column++) ...[
                    if (column > 0) SizedBox(width: spacing),
                    Expanded(
                      child: column < row.length
                          ? row[column]
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
