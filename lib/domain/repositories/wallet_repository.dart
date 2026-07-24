import '../entities/wallet.dart';

abstract class WalletRepository {
  Future<List<Wallet>> getWallets();

  Future<Wallet> getWalletById(String id);

  Future<double> getTotalBalance();
}
