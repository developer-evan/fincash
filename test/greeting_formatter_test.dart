import 'package:flutter_test/flutter_test.dart';

import 'package:fincash/core/utils/greeting_formatter.dart';

void main() {
  group('GreetingFormatter', () {
    test('firstNameFromFullName returns first token', () {
      expect(GreetingFormatter.firstNameFromFullName('Alex Johnson'), 'Alex');
    });

    test('greeting includes first name when provided', () {
      final greeting = GreetingFormatter.greeting(firstName: 'Alex');
      expect(greeting.contains('Alex'), isTrue);
    });
  });
}
