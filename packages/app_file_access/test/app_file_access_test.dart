import 'dart:typed_data';

import 'package:app_file_access/app_file_access.dart';
import 'package:cross_file/cross_file.dart';
import 'package:file_picker_platform_interface/file_picker_platform_interface.dart'
    as fp;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

base class _File extends fp.PlatformFile {
  new(this.name, this._bytes, {this.knownSize = true});

  @override
  final String name;
  final Uint8List _bytes;
  final bool knownSize;

  @override
  Uri get uri => Uri.parse('file:///tmp/$name');

  @override
  XFile get xFile => throw UnimplementedError();

  @override
  int? lengthSync() => knownSize ? _bytes.length : null;

  @override
  Future<int?> length() async => _bytes.length;

  @override
  Future<Uint8List> readAsBytes() async => _bytes;

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(_bytes);
}

final class _FakePicker extends fp.FilePickerPlatform
    with MockPlatformInterfaceMixin {
  List<fp.PlatformFile> result = [];
  bool fail = false;
  fp.FileType? type;
  List<String>? extensions;

  @override
  Future<List<fp.PlatformFile>> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    fp.FileType type = fp.FileType.any,
    List<String>? allowedExtensions,
    dynamic Function(fp.FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    fp.AndroidOptions androidOptions = const fp.AndroidOptions(),
    fp.DarwinOptions darwinOptions = const fp.DarwinOptions(),
    fp.WindowsOptions windowsOptions = const fp.WindowsOptions(),
    fp.LinuxOptions linuxOptions = const fp.LinuxOptions(),
    fp.WebOptions webOptions = const fp.WebOptions(),
  }) async {
    if (fail) throw StateError('picker');
    this.type = type;
    extensions = allowedExtensions;
    return result;
  }
}

FileSizeLimit limit(int bytes) =>
    FileSizeLimit.create(bytes).getOrElse((f) => fail('$f'));

FileExtension ext(String e) =>
    FileExtension.create(e).getOrElse((f) => fail('$f'));

void main() {
  group('value objects', () {
    test('FileExtension accepts short lowercase alphanumerics', () {
      expect(FileExtension.create('pdf').isRight(), isTrue);
      for (final bad in ['', '.pdf', 'PDF', 'a-b', 'x' * 11]) {
        expect(FileExtension.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(ext('pdf'), ext('pdf'));
      expect(ext('pdf').hashCode, ext('pdf').hashCode);
    });

    test('FileSizeLimit is 1 byte to 100 MB', () {
      expect(FileSizeLimit.create(1).isRight(), isTrue);
      expect(FileSizeLimit.create(FileSizeLimit.maxBytes).isRight(), isTrue);
      expect(FileSizeLimit.create(0).isLeft(), isTrue);
      expect(FileSizeLimit.create(FileSizeLimit.maxBytes + 1).isLeft(), isTrue);
      expect(limit(5), limit(5));
      expect(limit(5).hashCode, limit(5).hashCode);
    });
  });

  group('FilePickerPackageService', () {
    late _FakePicker picker;
    const service = FilePickerPackageService();

    setUp(() {
      picker = _FakePicker();
      fp.FilePickerPlatform.instance = picker;
    });

    test('cancelling is None, not a failure', () async {
      expect(
        await service.pickFile(maxSize: limit(10)),
        right<FilePickFailure, Option<PickedFile>>(const None()),
      );
    });

    test('returns the file when it fits', () async {
      picker.result = [
        _File('a.txt', Uint8List.fromList([1, 2, 3])),
      ];
      final result = await service.pickFile(maxSize: limit(3));
      final file = result.getRight().toNullable()!.toNullable()!;
      expect(file.name, 'a.txt');
      expect(file.bytes, [1, 2, 3]);
    });

    test('a file the platform cannot name is unavailable', () async {
      picker.result = [
        _File('  ', Uint8List.fromList([1])),
      ];
      expect(
        await service.pickFile(maxSize: limit(3)),
        left<FilePickFailure, Option<PickedFile>>(
          const FilePickFailure.unavailable(),
        ),
      );
    });

    test('filters by the allowed extensions, or accepts any', () async {
      await service.pickFile(
        maxSize: limit(10),
        allowedExtensions: {ext('pdf'), ext('png')},
      );
      expect(picker.type, fp.FileType.custom);
      expect(picker.extensions, unorderedEquals(['pdf', 'png']));

      await service.pickFile(maxSize: limit(10));
      expect(picker.type, fp.FileType.any);
      expect(picker.extensions, isNull);
    });

    test('a file over the limit is refused before reading', () async {
      picker.result = [_File('big.bin', Uint8List(11))];
      expect(
        await service.pickFile(maxSize: limit(10)),
        left<FilePickFailure, Option<PickedFile>>(
          FilePickFailure.tooLarge(limit(10)),
        ),
      );
    });

    test('an unknown size is looked up, then still enforced', () async {
      picker.result = [_File('big.bin', Uint8List(11), knownSize: false)];
      expect((await service.pickFile(maxSize: limit(10))).isLeft(), isTrue);
    });

    test('a size that only shows after reading is enforced too', () async {
      picker.result = [_LyingFile()];
      expect(
        await service.pickFile(maxSize: limit(10)),
        left<FilePickFailure, Option<PickedFile>>(
          FilePickFailure.tooLarge(limit(10)),
        ),
      );
    });

    test('picker errors become unavailable, never an exception', () async {
      picker.fail = true;
      expect(
        await service.pickFile(maxSize: limit(10)),
        left<FilePickFailure, Option<PickedFile>>(
          const FilePickFailure.unavailable(),
        ),
      );
    });
  });

  test('opt-in registers the service', () async {
    final getIt = GetIt.asNewInstance();
    initFileAccessPackage();
    await AppFileAccessPackageModule().init(GetItHelper(getIt));
    expect(getIt<FilePickerService>(), isA<FilePickerPackageService>());
  });
}

/// Reports no size up front and fewer bytes than it delivers.
base class _LyingFile extends _File {
  new() : super('lie.bin', Uint8List(11), knownSize: false);

  @override
  Future<int?> length() async => null;
}
