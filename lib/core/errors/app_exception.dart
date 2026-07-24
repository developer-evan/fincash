import 'failures.dart';

class AppException implements Exception {
  const AppException(this.failure);

  final Failure failure;

  String get message => failure.message;

  @override
  String toString() => failure.message;
}
