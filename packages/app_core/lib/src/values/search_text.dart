import 'package:diacritic/diacritic.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_text.freezed.dart';

/// Text prepared for searching and sorting: in lower case, without accents,
/// and with single spaces. "Zoe" finds "Zoë", and "strasse" finds "Straße".
///
/// Both what people type and what they look through have to be a [SearchText],
/// so that one with accents is never compared with one without.
///
/// Knows the accents of the languages written in Latin letters. Text in other
/// scripts is only put in lower case, and one that does not separate its words
/// (Chinese, Japanese, Thai) is only found from its start.
///
/// `copyWith` is disabled: it would let callers skip the preparation.
@Freezed(copyWith: false)
abstract class SearchText with _$SearchText implements Comparable<SearchText> {
  const new _();

  const factory _internal(String folded) = _SearchText;

  static final RegExp _spaces = RegExp(r'\s+');

  static final RegExp _apostrophes = RegExp('[‘’]');

  /// Prepares [text].
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it skips the preparation)
  static SearchText of(String text) => SearchText._internal(
    // `diacritic` makes one "s" of ß, and does not know ð or the raised U of
    // Innu-aimun.
    removeDiacritics(text.trim().replaceAll(RegExp('[ßẞ]'), 'ss'))
        .toLowerCase()
        .replaceAll('ð', 'd')
        .replaceAll('ᵁ', 'u')
        .replaceAll(_spaces, ' ')
        .replaceAll(_apostrophes, "'"),
  );

  /// Whether a word of [text] starts with this. Empty finds everything.
  ///
  /// Only the start of a word counts: people who type "art" look for "Art
  /// supplies", not for "Party".
  bool finds(SearchText text) => RegExp(
    r'(?:^|[^\p{L}\p{N}])' + RegExp.escape(folded),
    unicode: true,
  ).hasMatch(text.folded);

  /// Alphabetical order in which accents and capitals do not matter.
  @override
  int compareTo(SearchText other) => folded.compareTo(other.folded);
}
