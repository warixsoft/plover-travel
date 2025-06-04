import 'package:flutter_test/flutter_test.dart';
import 'package:plover/money.dart';

void main() {
  test('formatCents', () {
    expect(formatCents(89000), contains('890'));
  });
}
