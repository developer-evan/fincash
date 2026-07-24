import 'package:flutter/material.dart';

import '../../../../domain/entities/wallet.dart';

/// Maps wallet icon keys to Material icons for consistent UI rendering.
abstract final class WalletIconMapper {
  static IconData iconFor(Wallet wallet) {
    return switch (wallet.icon) {
      'savings' => Icons.savings_outlined,
      'business' => Icons.business_center_outlined,
      _ => Icons.account_balance_wallet_outlined,
    };
  }
}
