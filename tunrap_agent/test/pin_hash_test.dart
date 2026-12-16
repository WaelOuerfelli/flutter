import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/core/utils/pin_hash.dart';

void main() {
  test('le hash du PIN est déterministe et dépend du sel', () {
    expect(hashPin('123456', 's1'), hashPin('123456', 's1'));
    expect(hashPin('123456', 's1'), isNot(hashPin('123456', 's2')));
    expect(hashPin('123456', 's1'), isNot(hashPin('654321', 's1')));
  });
}
