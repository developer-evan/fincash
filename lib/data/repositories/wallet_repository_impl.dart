import '../../core/errors/app_exception.dart';
import '../../core/errors/failures.dart';
import '../../core/utils/network_delay.dart';
import '../../domain/entities/wallet.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../datasources/dummy_wallet_data.dart';

class WalletRepositoryImpl implements WalletRepository {
  WalletRepositoryImpl(this._data);

  final DummyWalletData _data;

  @override
  Future<List<Wallet>> getWallets() async {
    await simulateNetworkDelay();
    return _data.getAll().map((w) => w.toEntity()).toList();
  }

  @override
  Future<Wallet> getWalletById(String id) async {
    await simulateNetworkDelay();
    try {
      return _data.getById(id).toEntity();
    } on StateError catch (e) {
      throw AppException(NotFoundFailure(e.message));
    }
  }

  @override
  Future<double> getTotalBalance() async {
    await simulateNetworkDelay();
    return _data.getTotalBalance();
  }
}
