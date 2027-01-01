import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_stamp_painter.dart';
import 'package:wildlog/features/stats/domain/entities/milestone.dart';
import 'package:wildlog/theme/app_theme.dart';

/// The picture on a milestone's patch, in the manner of the old park
/// posters: peaks for parks, a road, the northern lights and a palm for the
/// areas, a flag on the summit for completing them all, stamps, a magnet, or
/// a tent at night. The higher the goal, the more there
/// is in it.
class MilestoneScenePainter extends CustomPainter {
  /// Creates the painter of the patch of [milestone]: in full colour once
  /// earned, in the greys of [scheme] before.
  const new({required this.milestone, required this.scheme});

  /// What the patch is for.
  final Milestone milestone;

  /// The colours of the page.
  final ColorScheme scheme;

  /// The scenes are drawn in a square of this side, then scaled.
  static const double _side = 100;
  static const Offset _middle = Offset(_side / 2, _side / 2);

  /// Where the ground starts.
  static const double _ground = 76;

  /// How many goals of its kind come before [milestone].
  static int tierOf(Milestone milestone) {
    final targets = switch (milestone.kind) {
      MilestoneKind.parksVisited => Milestone.parkTargets,
      MilestoneKind.lower48Parks ||
      MilestoneKind.alaskaParks ||
      MilestoneKind.islandParks ||
      MilestoneKind.parksCompleted => const <int>[],
      MilestoneKind.stamps => Milestone.stampTargets,
      MilestoneKind.magnets => Milestone.magnetTargets,
      MilestoneKind.nights => Milestone.nightTargets,
    };
    return milestone.isEveryPark
        ? targets.length
        : targets.indexOf(milestone.target);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final ink = milestone.isEarned ? _Inks.earned(milestone.kind) : _inksAhead;
    final tier = tierOf(milestone);
    canvas
      ..save()
      ..scale(size.width / _side, size.height / _side)
      ..save()
      ..clipPath(
        Path()..addOval(Rect.fromCircle(center: _middle, radius: _side / 2)),
      )
      ..drawPaint(Paint()..color = ink.sky);
    switch (milestone.kind) {
      case MilestoneKind.parksVisited:
        _range(canvas, ink, tier);
      case MilestoneKind.lower48Parks:
        _road(canvas, ink);
      case MilestoneKind.alaskaParks:
        _northernLights(canvas, ink);
      case MilestoneKind.islandParks:
        _island(canvas, ink);
      case MilestoneKind.parksCompleted:
        _summit(canvas, ink);
      case MilestoneKind.stamps:
        _stamps(canvas, ink, tier + 1);
      case MilestoneKind.magnets:
        _magnet(canvas, ink, isStrong: tier > 0);
      case MilestoneKind.nights:
        _camp(canvas, ink, isDeep: tier > 0);
    }
    final ring = milestone.isEarned ? 5.0 : 1.5;
    canvas
      ..restore()
      ..drawCircle(
        _middle,
        (_side - ring) / 2,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = ring
          ..color = ink.ring,
      )
      ..restore();
  }

  _Inks get _inksAhead {
    final sky = scheme.surfaceContainerHigh;
    Color shade(double alpha) =>
        Color.alphaBlend(scheme.onSurfaceVariant.withValues(alpha: alpha), sky);
    return _Inks(
      sky: sky,
      glow: shade(0.2),
      far: shade(0.3),
      near: shade(0.5),
      accent: shade(0.4),
      paper: shade(0.65),
      ring: shade(0.5),
    );
  }

  void _range(Canvas canvas, _Inks ink, int tier) {
    if (tier >= 4) _rays(canvas, ink.glow);
    final sun = Paint()..color = ink.glow;
    switch (tier) {
      case 0:
        canvas.drawCircle(const Offset(50, 36), 15, sun);
        _peak(canvas, ink, const Offset(50, 42), 32);
      case 1:
        canvas.drawCircle(const Offset(50, 36), 15, sun);
        _peak(canvas, ink, const Offset(30, 46), 27);
        _peak(canvas, ink, const Offset(70, 46), 27);
      default:
        canvas.drawCircle(const Offset(50, 36), 20, sun);
        _peak(canvas, ink, const Offset(23, 50), 24);
        _peak(canvas, ink, const Offset(77, 50), 24);
        _peak(canvas, ink, const Offset(50, 36), 30);
    }
    _floor(canvas, ink.near);
    if (tier >= 3) _pines(canvas, ink.near);
  }

  /// A road running to the horizon between mesas, into the sun.
  void _road(Canvas canvas, _Inks ink) {
    const horizon = 56.0;
    canvas
      ..drawCircle(const Offset(50, 34), 16, Paint()..color = ink.glow)
      ..drawRect(
        const Rect.fromLTRB(0, horizon, _side, _side),
        Paint()..color = ink.far,
      );
    final rock = Paint()..color = ink.accent;
    // Flat tops over steep walls, one broad and one narrow.
    for (final points in const [
      [
        Offset(1, horizon),
        Offset(7, 45),
        Offset(12, 42),
        Offset(15, 29),
        Offset(31, 29),
        Offset(34, 43),
        Offset(40, horizon),
      ],
      [
        Offset(63, horizon),
        Offset(68, 46),
        Offset(72, 44),
        Offset(74, 35),
        Offset(85, 35),
        Offset(88, 45),
        Offset(99, horizon),
      ],
    ]) {
      canvas.drawPath(Path()..addPolygon(points, true), rock);
    }
    canvas.drawPath(
      Path()..addPolygon(const [
        Offset(46, horizon),
        Offset(54, horizon),
        Offset(82, _side),
        Offset(18, _side),
      ], true),
      Paint()..color = ink.near,
    );
    // The middle line, longer the nearer it is.
    final line = Paint()..color = ink.paper;
    for (final (top, bottom) in [(60.0, 64.0), (69.0, 76.0), (82.0, 94.0)]) {
      double half(double y) => (y - horizon) * 0.07;
      canvas.drawPath(
        Path()..addPolygon([
          Offset(50 - half(top), top),
          Offset(50 + half(top), top),
          Offset(50 + half(bottom), bottom),
          Offset(50 - half(bottom), bottom),
        ], true),
        line,
      );
    }
  }

  /// A tall snowy range under the northern lights.
  void _northernLights(Canvas canvas, _Inks ink) {
    // Two curtains of light, hung across the sky.
    for (final (y, width, color) in [
      (25.0, 9.0, ink.accent),
      (13.0, 6.0, ink.glow),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(-4, y + 8)
          ..cubicTo(25, y - 14, 45, y + 16, 66, y)
          ..cubicTo(80, y - 10, 92, y - 6, 104, y - 12),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..color = color,
      );
    }
    final star = Paint()..color = ink.paper;
    for (final (x, y) in [(22.0, 42.0), (81.0, 30.0), (52.0, 9.0)]) {
      canvas.drawCircle(Offset(x, y), 1.8, star);
    }
    _peak(canvas, ink, const Offset(16, 56), 22);
    _peak(canvas, ink, const Offset(84, 52), 24);
    _peak(canvas, ink, const Offset(50, 33), 32);
    // A snowfield in front.
    canvas.drawPath(
      Path()
        ..moveTo(0, _ground)
        ..quadraticBezierTo(28, _ground - 8, 55, _ground - 1)
        ..quadraticBezierTo(78, _ground + 1, _side, _ground - 5)
        ..lineTo(_side, _side)
        ..lineTo(0, _side)
        ..close(),
      Paint()..color = ink.paper,
    );
  }

  /// A palm on an island, with a volcano behind it and the sea around.
  void _island(Canvas canvas, _Inks ink) {
    const sea = 68.0;
    canvas
      ..drawCircle(const Offset(31, 30), 12, Paint()..color = ink.glow)
      // The volcano, then its smoke.
      ..drawPath(
        Path()..addPolygon(const [
          Offset(2, sea),
          Offset(22, 49),
          Offset(30, 49),
          Offset(52, sea),
        ], true),
        Paint()..color = ink.far,
      );
    final smoke = Paint()..color = ink.paper;
    for (final (x, y, radius) in [(27.0, 45.0, 2.4), (31.0, 41.0, 3.2)]) {
      canvas.drawCircle(Offset(x, y), radius, smoke);
    }
    canvas
      ..drawRect(
        const Rect.fromLTRB(0, sea, _side, _side),
        Paint()..color = ink.near,
      )
      // The sand.
      ..drawOval(
        Rect.fromCenter(center: const Offset(63, 72), width: 48, height: 14),
        Paint()..color = ink.glow,
      )
      // The trunk, leaning.
      ..drawPath(
        Path()
          ..moveTo(68, 70)
          ..quadraticBezierTo(69, 48, 57, 32),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..color = ink.paper,
      );
    final leaf = Paint()..color = ink.accent;
    const crown = Offset(57, 31);
    // Each frond arches out from the crown and droops to its tip.
    for (final (tip, bend) in [
      (const Offset(30, 38), const Offset(36, 18)),
      (const Offset(36, 16), const Offset(52, 12)),
      (const Offset(66, 11), const Offset(52, 10)),
      (const Offset(85, 24), const Offset(73, 12)),
      (const Offset(82, 47), const Offset(82, 26)),
    ]) {
      final under = (crown.translate(0, 6) + tip) / 2;
      canvas.drawPath(
        Path()
          ..moveTo(crown.dx, crown.dy)
          ..quadraticBezierTo(bend.dx, bend.dy, tip.dx, tip.dy)
          ..quadraticBezierTo(under.dx, under.dy - 4, crown.dx, crown.dy + 3)
          ..close(),
        leaf,
      );
    }
    final wave = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..color = ink.paper;
    for (final (x, y) in [(14.0, 82.0), (42.0, 88.0), (70.0, 83.0)]) {
      canvas.drawPath(
        Path()
          ..moveTo(x, y)
          ..quadraticBezierTo(x + 4, y - 4, x + 8, y)
          ..quadraticBezierTo(x + 12, y + 4, x + 16, y),
        wave,
      );
    }
  }

  void _summit(Canvas canvas, _Inks ink) {
    _rays(canvas, ink.glow);
    _peak(canvas, ink, const Offset(50, 36), 38);
    _floor(canvas, ink.near);
    _pines(canvas, ink.near);
    canvas
      ..drawLine(
        const Offset(50, 37),
        const Offset(50, 13),
        Paint()
          ..strokeWidth = 2
          ..color = ink.near,
      )
      ..drawPath(
        Path()..addPolygon(const [
          Offset(51, 13),
          Offset(70, 19),
          Offset(51, 25),
        ], true),
        Paint()..color = ink.accent,
      );
  }

  void _stamps(Canvas canvas, _Inks ink, int count) {
    // Drawn at twice the size, so that the holes along the edges are small.
    const paper = Size(80, 100);
    for (var i = 0; i < count; i++) {
      // Fanned out from the middle.
      final turn = i - (count - 1) / 2;
      canvas
        ..save()
        ..translate(50 + turn * 15, 50 + turn.abs() * 3)
        ..rotate(turn * 14 * math.pi / 180)
        ..scale(0.5)
        ..translate(-paper.width / 2, -paper.height / 2);
      final outline = PerforatedPaperPainter.outline(paper);
      final picture = (Offset.zero & paper).deflate(13);
      canvas
        ..drawPath(outline, Paint()..color = ink.paper)
        // Sets a stamp apart from the one below.
        ..drawPath(
          outline,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3
            ..color = ink.sky,
        )
        ..drawRect(picture, Paint()..color = ink.glow)
        ..drawPath(
          Path()..addPolygon([
            picture.bottomLeft,
            picture.center.translate(0, -10),
            picture.bottomRight,
          ], true),
          Paint()..color = ink.accent,
        )
        ..restore();
    }
  }

  void _magnet(Canvas canvas, _Inks ink, {required bool isStrong}) {
    const left = 34.0;
    const right = _side - left;
    final arm = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 15
      ..color = ink.accent;
    final tip = Paint()
      ..strokeWidth = 15
      ..color = ink.paper;
    canvas
      ..drawPath(
        Path()
          ..moveTo(left, 34)
          ..lineTo(left, 56)
          ..arcToPoint(
            const Offset(right, 56),
            radius: const Radius.circular((right - left) / 2),
            clockwise: false,
          )
          ..lineTo(right, 34),
        arm,
      )
      ..drawLine(const Offset(left, 34), const Offset(left, 45), tip)
      ..drawLine(const Offset(right, 34), const Offset(right, 45), tip);
    final pull = Paint()
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..color = ink.near;
    for (final (from, to) in [
      (const Offset(left, 28), const Offset(left, 20)),
      (const Offset(right, 28), const Offset(right, 20)),
      (const Offset(23, 29), const Offset(18, 23)),
      (const Offset(77, 29), const Offset(82, 23)),
      if (isStrong) ...[
        (const Offset(50, 30), const Offset(50, 14)),
        (const Offset(43, 29), const Offset(41, 20)),
        (const Offset(57, 29), const Offset(59, 20)),
        (const Offset(50, 86), const Offset(50, 91)),
        (const Offset(34, 82), const Offset(31, 87)),
        (const Offset(66, 82), const Offset(69, 87)),
      ],
    ]) {
      canvas.drawLine(from, to, pull);
    }
  }

  void _camp(Canvas canvas, _Inks ink, {required bool isDeep}) {
    final star = Paint()..color = ink.paper;
    for (final (x, y) in [
      (24.0, 36.0),
      (76.0, 36.0),
      (33.0, 20.0),
      (67.0, 20.0),
      if (isDeep) ...[
        (14.0, 48.0),
        (86.0, 48.0),
        (34.0, 46.0),
        (66.0, 46.0),
        (21.0, 25.0),
        (79.0, 25.0),
        (42.0, 10.0),
        (58.0, 10.0),
      ],
    ]) {
      canvas.drawCircle(Offset(x, y), 1.6, star);
    }
    final moon = Path()
      ..addOval(Rect.fromCircle(center: const Offset(50, 25), radius: 9));
    final bite = Path()
      ..addOval(Rect.fromCircle(center: const Offset(54, 22), radius: 8));
    canvas.drawPath(
      Path.combine(PathOperation.difference, moon, bite),
      Paint()..color = ink.glow,
    );
    _floor(canvas, ink.far);
    if (isDeep) _pines(canvas, ink.far);
    canvas
      ..drawPath(
        Path()..addPolygon(const [
          Offset(50, 42),
          Offset(24, 80),
          Offset(76, 80),
        ], true),
        Paint()..color = ink.accent,
      )
      ..drawPath(
        Path()..addPolygon(const [
          Offset(50, 54),
          Offset(41, 80),
          Offset(59, 80),
        ], true),
        Paint()..color = ink.near,
      );
  }

  /// A peak with snow on it, down to the ground.
  static void _peak(Canvas canvas, _Inks ink, Offset top, double half) {
    final slope = half / (_ground - top.dy);
    Offset at(double down, double across) =>
        top + Offset(down * slope * across, down);
    canvas
      ..drawPath(
        Path()..addPolygon([
          top,
          Offset(top.dx + half, _ground),
          Offset(top.dx - half, _ground),
        ], true),
        Paint()..color = ink.far,
      )
      ..drawPath(
        Path()..addPolygon([
          top,
          at(13, 1),
          at(10, 0.4),
          at(15, 0),
          at(10, -0.4),
          at(13, -1),
        ], true),
        Paint()..color = ink.paper,
      );
  }

  static void _floor(Canvas canvas, Color color) => canvas.drawRect(
    const Rect.fromLTRB(0, _ground, _side, _side),
    Paint()..color = color,
  );

  /// Two stands of pines, left and right.
  static void _pines(Canvas canvas, Color color) {
    final paint = Paint()..color = color;
    for (final (x, height) in [(14.0, 22.0), (25.0, 16.0), (35.0, 11.0)]) {
      for (final middle in [x, _side - x]) {
        canvas.drawPath(
          Path()..addPolygon([
            Offset(middle, _ground - height),
            Offset(middle + height * 0.32, _ground + 1),
            Offset(middle - height * 0.32, _ground + 1),
          ], true),
          paint,
        );
      }
    }
  }

  /// Light fanning out from behind the summit.
  static void _rays(Canvas canvas, Color color) {
    const from = Offset(50, 36);
    const count = 12;
    final paint = Paint()..color = color;
    for (var i = 0; i < count; i++) {
      const half = math.pi / count / 2;
      final angle = i * 2 * math.pi / count + math.pi / count;
      canvas.drawPath(
        Path()..addPolygon([
          from,
          from + Offset.fromDirection(angle - half, _side),
          from + Offset.fromDirection(angle + half, _side),
        ], true),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(MilestoneScenePainter oldDelegate) =>
      oldDelegate.milestone != milestone || oldDelegate.scheme != scheme;
}

/// What each part of a scene is drawn in.
class _Inks {
  const new({
    required this.sky,
    required this.glow,
    required this.far,
    required this.near,
    required this.accent,
    required this.paper,
    required this.ring,
  });

  /// The colours of an earned patch, a ground of its own for each [kind].
  factory earned(MilestoneKind kind) {
    final colors = AppTheme.patchColors;
    return _Inks(
      sky: switch (kind) {
        MilestoneKind.parksVisited => colors.secondary,
        MilestoneKind.parksCompleted => colors.secondary,
        MilestoneKind.lower48Parks => colors.secondary,
        MilestoneKind.alaskaParks => colors.surface,
        MilestoneKind.islandParks => colors.secondary,
        MilestoneKind.stamps => colors.surfaceContainerHigh,
        MilestoneKind.magnets => colors.tertiary,
        MilestoneKind.nights => colors.surface,
      },
      glow: colors.tertiary,
      far: colors.outlineVariant,
      near: colors.surface,
      // The northern lights are the colour of ice.
      accent: kind == MilestoneKind.alaskaParks
          ? colors.secondary
          : colors.primary,
      paper: colors.onSurface,
      ring: colors.primary,
    );
  }

  final Color sky;
  final Color glow;
  final Color far;
  final Color near;
  final Color accent;
  final Color paper;
  final Color ring;
}
