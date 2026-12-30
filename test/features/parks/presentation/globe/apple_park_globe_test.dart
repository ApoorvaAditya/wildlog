import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe.dart';
import 'package:world_globe/world_globe.dart';

import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  late List<Map<Object?, Object?>> views;
  late List<MethodCall> told;
  late List<String> opened;

  setUp(() {
    views = [];
    told = [];
    opened = [];
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
      call,
    ) async {
      if (call.arguments
          case {
            'id': final int id,
            'viewType': 'world_globe',
            'params': final Uint8List params,
          }
          when call.method == 'create') {
        if (const StandardMessageCodec().decodeMessage(
              ByteData.sublistView(Uint8List.fromList(params)),
            )
            case final Map<Object?, Object?> decoded) {
          views.add({'id': id, ...decoded});
        }
        messenger.setMockMethodCallHandler(
          MethodChannel('world_globe/$id'),
          (call) async => told.add(call),
        );
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(
        SystemChannels.platform_views,
        null,
      ),
    );
  });

  Future<void> pump(
    WidgetTester tester, [
    Map<String, ParkStatus> statuses = const {},
  ]) => tester.pumpApp(
    Scaffold(
      body: ParkGlobe(
        overview: overviewOf(statuses),
        onParkSelected: (park) => opened.add(park.id.value),
      ),
    ),
  );

  Future<void> say(String method, Object arguments) =>
      messenger.handlePlatformMessage(
        'world_globe/${views.single['id']}',
        const StandardMethodCodec().encodeMethodCall(
          MethodCall(method, arguments),
        ),
        (_) {},
      );

  testWidgets("is Apple's globe with a dot per park, and a tap opens one", (
    tester,
  ) async {
    await pump(tester);
    await tester.pumpAndSettle();
    expect(find.byType(WorldGlobe), findsOneWidget);
    final view = views.single;
    expect(view['shapes'], isEmpty);
    expect(view['dots'], hasLength(6));
    expect(view['dotRadius'], 30000);
    expect(view['fills'], hasLength(3));

    await say('tap', {'lat': 37.31, 'lng': -113.04, 'reach': 0.5});
    await say('tap', {'lat': 0.0, 'lng': 0.0, 'reach': 0.5});
    expect(opened, ['zion']);

    // A new status repaints the dots without a new view.
    await pump(tester, {'zion': ParkStatus.completed});
    await tester.pumpAndSettle();
    expect(views, hasLength(1));
    expect(told.map((c) => c.method), contains('paint'));
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
