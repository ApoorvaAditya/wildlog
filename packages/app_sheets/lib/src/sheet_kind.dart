import 'package:app_sheets/src/sheet_texts.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sheet_kind.freezed.dart';

/// What a sheet is for.
@freezed
sealed class SheetKind with _$SheetKind {
  /// It is about what is behind it, such as a chart or a picture, so both stay
  /// in use: the sheet rests at one of three heights. [texts] tell screen
  /// readers which.
  const factory resizable(SheetTexts texts) = ResizableSheet;

  /// It covers what is behind it until it is closed.
  const factory page() = PageSheet;
}
