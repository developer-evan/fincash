import '../models/wallet_model.dart';

/// In-memory wallet store with balance mutation support.
class DummyWalletData {
  DummyWalletData() {
    _wallets = _seedWallets.map((w) => w.copyWith()).toList();
  }

  late List<WalletModel> _wallets;

  static const List<WalletModel> _seedWallets = [
    WalletModel(
      id: 'wallet_main',
      name: 'Main',
      balance: 4250.00,
      currency: 'USD',
      icon: 'wallet',
    ),
    WalletModel(
      id: 'wallet_savings',
      name: 'Savings',
      balance: 12800.00,
      currency: 'USD',
      icon: 'savings',
    ),
    WalletModel(
      id: 'wallet_business',
      name: 'Business',
      balance: 890.00,
      currency: 'USD',
      icon: 'business',
    ),
  ];

  List<WalletModel> getAll() {
    return _wallets.map((w) => w.copyWith()).toList();
  }

  WalletModel getById(String id) {
    return _wallets.firstWhere(
      (w) => w.id == id,
      orElse: () => throw StateError('Wallet not found'),
    );
  }

  double getTotalBalance() {
    return _wallets.fold(0, (sum, w) => sum + w.balance);
  }

  void deductBalance({required String walletId, required double amount}) {
    final index = _wallets.indexWhere((w) => w.id == walletId);
    if (index == -1) {
      throw StateError('Wallet not found');
    }

    final wallet = _wallets[index];
    if (wallet.balance < amount) {
      throw StateError('Insufficient funds');
    }

    _wallets[index] = wallet.copyWith(balance: wallet.balance - amount);
  }
}
