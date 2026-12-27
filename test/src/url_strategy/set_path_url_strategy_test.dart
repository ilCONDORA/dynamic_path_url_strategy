import 'package:dynamic_path_url_strategy/dynamic_path_url_strategy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// Checks that the call is safe where there is no address bar: this test runs on the computer, not in a browser, so
  /// it says nothing about the web.
  test('setPathUrlStrategy throws no error outside the web', () {
    // Arrange
    // The function is deprecated for the apps, but here it is the code under test.
    // ignore: deprecated_member_use_from_same_package
    const void Function() functionUnderTest = setPathUrlStrategy;

    // Act and Assert: returnsNormally calls the function, and fails if it throws.
    expect(functionUnderTest, returnsNormally);
  });
}
