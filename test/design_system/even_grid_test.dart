import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/even_grid.dart';

import '../helpers/pump_app.dart';

void main() {
  group('EvenGrid.rowsOf', () {
    test('prefers a number of columns that divides the cells', () {
      expect(EvenGrid.rowsOf(8, 3), [2, 2, 2, 2]);
      expect(EvenGrid.rowsOf(8, 5), [4, 4]);
      expect(EvenGrid.rowsOf(3, 7), [3]);
    });

    test('balances the rows otherwise, never leaving one alone', () {
      expect(EvenGrid.rowsOf(5, 3), [3, 2]);
      expect(EvenGrid.rowsOf(13, 3), [3, 3, 3, 2, 2]);
    });

    test('handles one column and no cells', () {
      expect(EvenGrid.rowsOf(3, 1), [1, 1, 1]);
      expect(EvenGrid.rowsOf(0, 3), isEmpty);
    });
  });

  testWidgets('fills the width in every row', (tester) async {
    await tester.pumpApp(
      Center(
        child: SizedBox(
          width: 320,
          child: EvenGrid(
            minCellWidth: 96,
            children: [
              for (var i = 0; i < 5; i++)
                SizedBox(key: ValueKey(i), height: 20 + i * 10),
            ],
          ),
        ),
      ),
    );
    Rect cell(int i) => tester.getRect(find.byKey(ValueKey(i)));
    expect(cell(0).width, moreOrLessEquals(cell(2).width));
    expect(cell(0).height, cell(2).height);
    expect(cell(3).width, moreOrLessEquals(cell(4).width));
    expect(cell(3).left, cell(0).left);
    expect(cell(4).right, cell(2).right);
    expect(cell(1).left - cell(0).right, 8);
  });
}
