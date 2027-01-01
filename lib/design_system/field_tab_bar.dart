import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One place the tab bar goes to.
typedef FieldTab = ({AppIcon icon, String label});

/// The bar at the foot of the main screens, like a sign: the [tabs] in a
/// rounded panel, and the add button to its right.
class FieldTabBar extends StatelessWidget {
  /// Creates the bar.
  const new({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
    required this.addLabel,
    required this.onAdd,
    super.key,
  });

  /// Where the bar goes, in order.
  final List<FieldTab> tabs;

  /// The tab that is showing.
  final int selectedIndex;

  /// Called with the index of the tab the user picked.
  final ValueChanged<int> onSelected;

  /// What the add button does, for screen readers and its tooltip.
  final String addLabel;

  /// Called when the user taps the add button; `null` turns it off.
  final VoidCallback? onAdd;

  /// Height of the bar and the side of the add button.
  static const double height = 60;

  /// The most a tab's label grows with the user's text size.
  static const double maxLabelScale = 1.3;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    return SafeArea(
      top: false,
      minimum: EdgeInsets.all(context.spacing.sm),
      child: Row(
        children: [
          Expanded(
            // A Material, not a Container, so the tabs' ink shows on it.
            child: Material(
              color: colors.surfaceContainer,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: Row(
                children: [
                  for (final (index, tab) in tabs.indexed)
                    Expanded(
                      child: _Tab(
                        tab: tab,
                        isSelected: index == selectedIndex,
                        onTap: () => onSelected(index),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(width: context.spacing.sm),
          Tooltip(
            message: addLabel,
            excludeFromSemantics: true,
            child: Semantics(
              button: true,
              label: addLabel,
              excludeSemantics: true,
              enabled: onAdd != null,
              onTap: onAdd,
              child: Material(
                color: onAdd == null
                    ? colors.onSurface.withValues(alpha: 0.12)
                    : colors.primary,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: onAdd,
                  child: SizedBox.square(
                    dimension: height,
                    child: Icon(
                      AppIcons.add.of(context),
                      color: onAdd == null
                          ? colors.onSurface.withValues(alpha: 0.38)
                          : colors.onPrimary,
                      size: 30,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const new({required this.tab, required this.isSelected, required this.onTap});

  final FieldTab tab;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final color = isSelected ? colors.onSurface : colors.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: isSelected,
      label: tab.label,
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: FieldTabBar.height),
          padding: EdgeInsets.symmetric(
            horizontal: context.spacing.xs / 2,
            vertical: context.spacing.xs,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(tab.icon.of(context), color: color, size: 22),
              // A long label or large text shrinks to stay whole. Growth is
              // capped, as in Material's navigation bar, so that a short
              // label does not dwarf a long one beside it.
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: FieldTabBar.maxLabelScale,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    tab.label,
                    maxLines: 1,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: color,
                      fontWeight: isSelected
                          ? FontWeight.w800
                          : FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
