import 'package:app_core/app_core.dart';
import 'package:test/test.dart';

void main() {
  bool finds(String query, String text) =>
      SearchText.of(query).finds(SearchText.of(text));

  test('accents and capitals do not matter, on either side', () {
    for (final (query, text) in [
      ('zoe', 'Zoë'),
      ('ZOË', 'zoe'),
      ('strasse', 'Straße'),
      ('oeuvre', 'Œuvre'),
      ('gudrun', 'Guðrún'),
      ('lodz', 'Łódź'),
      ('istanbul', 'İstanbul'),
      ("rock'n", 'Rock’n’Roll'),
      // The accent is a character of its own.
      ('café', 'Cafe\u0301'),
    ]) {
      expect(finds(query, text), isTrue, reason: '$query in $text');
    }
  });

  test('finds the start of any word', () {
    expect(finds('sup', 'Art supplies'), isTrue);
    expect(finds('art sup', 'Art supplies'), isTrue);
    expect(finds('sup', 'Art-supplies'), isTrue);
    expect(finds('art', 'Party'), isFalse);
    // An accent does not end a word.
    expect(finds('ole', 'Création école'), isFalse);
  });

  test('the names of Canadian parks are found as they are typed', () {
    for (final (typed, name) in [
      ("naats'ihch’oh", "Nááts'įhch'oh"),
      ('thaidene nene', 'Thaidene Nëné'),
      ('uapishku', 'Akami-Uapishkᵁ-KakKasuak-Mealy Mountains'),
    ]) {
      expect(finds(typed, name), isTrue, reason: typed);
    }
  });

  test('spaces around and between do not matter', () {
    expect(finds('  art   supplies ', 'Art supplies'), isTrue);
  });

  test('nothing typed finds everything', () {
    expect(finds('', 'Party'), isTrue);
    expect(finds(' ', ''), isTrue);
  });

  test('what people type is not a pattern', () {
    expect(finds('.*', 'Party'), isFalse);
    expect(finds('c++', 'Learn C++'), isTrue);
  });

  test('other scripts are found, too', () {
    expect(finds('привет', 'Привет, мир'), isTrue);
    expect(finds('мир', 'Привет, мир'), isTrue);
  });

  test('sorts as people expect', () {
    final names = ['Zoe', 'Éric', 'adam', 'Émile']
      ..sort((a, b) => SearchText.of(a).compareTo(SearchText.of(b)));
    expect(names, ['adam', 'Émile', 'Éric', 'Zoe']);
  });
}
