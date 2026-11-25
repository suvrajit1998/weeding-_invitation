import 'package:bengali_invite/utils/bn.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('bnDigits converts ASCII digits and keeps other characters', () {
    expect(bnDigits('14 Feb 2027'), '১৪ Feb ২০২৭');
  });

  test('bn2 pads to two digits', () {
    expect(bn2(5), '০৫');
    expect(bn2(42), '৪২');
  });
}
