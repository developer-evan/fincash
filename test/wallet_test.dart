import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fincash/domain/entities/wallet.dart';
import 'package:fincash/features/wallet/presentation/utils/wallet_icon_mapper.dart';

void main() {
  group('WalletIconMapper', () {
    test('returns icons for known wallet types', () {
      const mainWallet = Wallet(
        id: '1',
        name: 'Main',
        balance: 100,
        currency: 'USD',
        icon: 'wallet',
      );
      const savingsWallet = Wallet(
        id: '2',
        name: 'Savings',
        balance: 100,
        currency: 'USD',
        icon: 'savings',
      );
      const businessWallet = Wallet(
        id: '3',
        name: 'Business',
        balance: 100,
        currency: 'USD',
        icon: 'business',
      );

      expect(WalletIconMapper.iconFor(mainWallet), Icons.account_balance_wallet_outlined);
      expect(WalletIconMapper.iconFor(savingsWallet), Icons.savings_outlined);
      expect(WalletIconMapper.iconFor(businessWallet), Icons.business_center_outlined);
    });
  });
}
