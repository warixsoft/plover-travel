import 'package:flutter_test/flutter_test.dart';
import 'package:plover/money.dart';

void main() {
  test('parse', () {
    expect(parseDollarsToCents('890'), 89000);
  });
}
