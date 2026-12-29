import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/widgets.dart';
import 'package:template/l10n/l10n.dart';

import 'pseudo_localizations.dart';

const Map<String, String> _accents = {
  'a': 'à',
  'b': 'ƀ',
  'c': 'ç',
  'd': 'ð',
  'e': 'é',
  'f': 'ƒ',
  'g': 'ĝ',
  'h': 'ĥ',
  'i': 'î',
  'j': 'ĵ',
  'k': 'ķ',
  'l': 'ļ',
  'm': 'ɱ',
  'n': 'ñ',
  'o': 'ô',
  'p': 'þ',
  'q': 'ɋ',
  'r': 'ŕ',
  's': 'š',
  't': 'ţ',
  'u': 'û',
  'v': 'ṽ',
  'w': 'ŵ',
  'x': 'ẋ',
  'y': 'ý',
  'z': 'ž',
  'A': 'À',
  'B': 'Ɓ',
  'C': 'Ç',
  'D': 'Ð',
  'E': 'É',
  'F': 'Ƒ',
  'G': 'Ĝ',
  'H': 'Ĥ',
  'I': 'Î',
  'J': 'Ĵ',
  'K': 'Ķ',
  'L': 'Ļ',
  'M': 'Ṁ',
  'N': 'Ñ',
  'O': 'Ô',
  'P': 'Þ',
  'Q': 'Ɋ',
  'R': 'Ŕ',
  'S': 'Š',
  'T': 'Ţ',
  'U': 'Û',
  'V': 'Ṽ',
  'W': 'Ŵ',
  'X': 'Ẋ',
  'Y': 'Ý',
  'Z': 'Ž',
};

/// [text] with every letter accented, about 40% longer (extra words, so it
/// can wrap like real text), and wrapped in brackets: `Retry` becomes
/// `[Ŕéţŕý ƒîļļ]`. Digits, spaces and punctuation are kept.
///
/// An empty string stays empty.
String pseudoLocalize(String text) {
  if (text.isEmpty) return text;
  final accented = text.split('').map((c) => _accents[c] ?? c).join();
  final extra = (text.length * 0.4).ceil();
  final padding = StringBuffer();
  while (padding.length < extra) {
    padding.write(' ƒîļļ');
  }
  return '[$accented$padding]';
}

/// Whether [text] shows no letters that were not pseudo-localized: it is a
/// pseudo-localized string, or it has no letters at all (a number, an icon).
bool isPseudoLocalized(String text) =>
    (text.startsWith('[') && text.endsWith(']')) ||
    !text.contains(RegExp('[A-Za-z]'));

/// Loads [PseudoAppLocalizations] for English, in place of the real ones.
final class PseudoLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  /// Creates the delegate.
  const new();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en';

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(PseudoAppLocalizations());

  @override
  bool shouldReload(PseudoLocalizationsDelegate old) => false;
}

/// The app's delegates with the real strings replaced by pseudo ones.
final List<LocalizationsDelegate<Object>> pseudoLocalizationsDelegates = [
  const PseudoLocalizationsDelegate(),
  ...appLocalizationsDelegates.skip(1),
];
