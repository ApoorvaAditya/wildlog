import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Cells that fill the width they are given: equal widths and heights in a
/// row, equal gaps, and never a hole at the end.
///
/// As many cells share a row as fit at [minCellWidth], which grows with the
/// text. A number of columns that divides the cells is preferred; without
/// one, the rows differ by at most one cell and each still fills the width.
class EvenGrid extends StatelessWidget {
  /// Lays out [children].
  const new({required this.minCellWidth, required this.children, super.key});

  /// Narrowest a cell gets at the normal text size.
  final double minCellWidth;

  /// The cells, in reading order.
  final List<Widget> children;

  /// How many of [count] cells go in each row, at most [most] to a row.
  static List<int> rowsOf(int count, int most) {
    if (count == 0) return const [];
    final widest = most.clamp(1, count);
    for (var columns = widest; columns > 1; columns--) {
      if (count % columns == 0) {
        return List.filled(count ~/ columns, columns);
      }
    }
    final rows = (count / widest).ceil();
    return [
      for (var row = 0; row < rows; row++)
        count ~/ rows + (row < count % rows ? 1 : 0),
    ];
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final gap = context.spacing.sm;
      final least = MediaQuery.textScalerOf(context).scale(minCellWidth);
      final most = math.max(
        1,
        ((constraints.maxWidth + gap) / (least + gap)).floor(),
      );
      var start = 0;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: [
          for (final length in rowsOf(children.length, most))
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: gap,
                children: [
                  for (final child in children.sublist(start, start += length))
                    Expanded(child: child),
                ],
              ),
            ),
        ],
      );
    },
  );
}
