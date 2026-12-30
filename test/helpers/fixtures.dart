import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';

/// A valid [HttpUrl]; fails the test if [url] is invalid.
HttpUrl httpUrlOf(String url) =>
    HttpUrl.create(url).getOrElse((f) => fail('$f'));
