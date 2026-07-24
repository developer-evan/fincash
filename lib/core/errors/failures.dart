sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

final class InsufficientBalanceFailure extends Failure {
  const InsufficientBalanceFailure(super.message);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
