import 'package:material_ui/material_ui.dart';

/// The page of one of the tabs. It takes the place of the tab before it at
/// once, and moves the way the platform's pages do when another page comes
/// over it: on iOS it slides aside under the new one.
class TabPage extends Page<void> {
  /// Creates the page that shows [child].
  const new({required this.child, super.key});

  /// The tab's screen.
  final Widget child;

  @override
  Route<void> createRoute(BuildContext context) => _TabRoute(this);
}

class _TabRoute extends PageRoute<void>
    with MaterialRouteTransitionMixin<void> {
  new(this._first) : super(settings: _first);

  final TabPage _first;

  @override
  Widget buildContent(BuildContext context) {
    // The newest page: its child changes when the router builds again.
    final page = settings;
    return page is TabPage ? page.child : _first.child;
  }

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Duration get reverseTransitionDuration => Duration.zero;
}
