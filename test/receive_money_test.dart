import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fincash/domain/entities/user.dart';
import 'package:fincash/features/auth/presentation/providers/auth_provider.dart';
import 'package:fincash/features/receive_money/presentation/receive_money_screen.dart';

const _demoUser = User(
  id: 'user_1',
  fullName: 'Alex Johnson',
  email: 'demo@fincash.com',
  phone: '+1 555 0100',
  avatarUrl: '',
  accountNumber: 'FC-2024-789012',
);

void main() {
  testWidgets('receive money screen shows account details', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authStateProvider.overrideWith(
            () => _MockAuthNotifier(const AuthState(user: _demoUser)),
          ),
        ],
        child: const MaterialApp(home: ReceiveMoneyScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Receive Money'), findsOneWidget);
    expect(find.text('Alex Johnson'), findsWidgets);
    expect(find.text('FC-2024-789012'), findsWidgets);
    expect(find.text('Account Details'), findsOneWidget);
    expect(find.text('Copy All Details'), findsOneWidget);
  });
}

class _MockAuthNotifier extends AuthNotifier {
  _MockAuthNotifier(this._state);

  final AuthState _state;

  @override
  Future<AuthState> build() async => _state;
}
