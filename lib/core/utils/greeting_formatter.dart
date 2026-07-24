import '../constants/app_strings.dart';

/// Time-based greeting with optional first name.
abstract final class GreetingFormatter {
  static String greeting({String? firstName}) {
    final hour = DateTime.now().hour;
    final String timeGreeting;
    if (hour < 12) {
      timeGreeting = AppStrings.goodMorning;
    } else if (hour < 17) {
      timeGreeting = AppStrings.goodAfternoon;
    } else {
      timeGreeting = AppStrings.goodEvening;
    }

    if (firstName == null || firstName.isEmpty) return timeGreeting;
    return '$timeGreeting, $firstName';
  }

  static String firstNameFromFullName(String fullName) {
    return fullName.trim().split(' ').first;
  }
}
