import 'package:app_skeleton/src/skeleton.dart';
import 'package:app_skeleton/src/skeleton_label.dart';
import 'package:material_ui/material_ui.dart';

/// A list-row placeholder: an optional round leading shape and two text
/// lines. Use inside a [Skeleton] (or use [SkeletonList]).
class SkeletonListTile extends StatelessWidget {
  /// Creates the row; [hasLeading] adds the round leading shape.
  const new({this.hasLeading = true, super.key});

  /// Whether to show the leading circle (avatar, icon).
  final bool hasLeading;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.symmetric(
      horizontal: 16,
      vertical: 12,
    ),
    child: Row(
      children: [
        if (hasLeading) ...[
          const SkeletonBone.circle(diameter: 40),
          const SizedBox(width: 16),
        ],
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SkeletonBone.line(widthFactor: 0.7, height: 16),
              SizedBox(height: 8),
              SkeletonBone.line(widthFactor: 0.45),
            ],
          ),
        ),
      ],
    ),
  );
}

/// A skeleton of a list: [itemCount] [SkeletonListTile]s, 1 to [maxItems].
class SkeletonList extends StatelessWidget {
  /// Creates a list placeholder (default [defaultItemCount] rows).
  const new({
    required this.label,
    this.itemCount = defaultItemCount,
    this.hasLeading = true,
    super.key,
  }) : assert(itemCount >= 1 && itemCount <= maxItems, 'itemCount in 1..20');

  /// Rows shown by default.
  static const int defaultItemCount = 6;

  /// Most rows allowed (a skeleton is a hint, not the whole list).
  static const int maxItems = 20;

  /// What screen readers announce.
  final SkeletonLabel label;

  /// How many rows to show.
  final int itemCount;

  /// Whether rows have a leading circle.
  final bool hasLeading;

  @override
  Widget build(BuildContext context) => Skeleton(
    label: label,
    child: SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          for (var i = 0; i < itemCount; i++)
            SkeletonListTile(hasLeading: hasLeading),
        ],
      ),
    ),
  );
}
