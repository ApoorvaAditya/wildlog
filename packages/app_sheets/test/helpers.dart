import 'package:app_sheets/app_sheets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The words of a sheet, valid.
final SheetTexts texts = SheetTexts.create(
  handle: 'Size of the panel',
  peek: 'Small',
  half: 'Half of the screen',
  full: 'Whole screen',
).getOrElse((failure) => fail('$failure'));

/// The kind that rests at three heights.
final SheetKind resizable = SheetKind.resizable(texts);
