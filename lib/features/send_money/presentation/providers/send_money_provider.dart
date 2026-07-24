import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/providers/repository_providers.dart';
import '../../../../core/providers/transaction_providers.dart';
import '../../../../core/providers/wallet_providers.dart';
import '../../../../domain/entities/recipient.dart';
import '../../../../domain/entities/transaction.dart';
import '../../../../domain/entities/wallet.dart';

/// In-memory draft for the send-money flow.
class SendMoneyState {
  const SendMoneyState({
    this.recipientId,
    this.walletId,
    this.amount = '',
    this.note = '',
    this.isSubmitting = false,
    this.completedTransaction,
  });

  final String? recipientId;
  final String? walletId;
  final String amount;
  final String note;
  final bool isSubmitting;
  final Transaction? completedTransaction;

  SendMoneyState copyWith({
    String? recipientId,
    String? walletId,
    String? amount,
    String? note,
    bool? isSubmitting,
    Transaction? completedTransaction,
    bool clearTransaction = false,
  }) {
    return SendMoneyState(
      recipientId: recipientId ?? this.recipientId,
      walletId: walletId ?? this.walletId,
      amount: amount ?? this.amount,
      note: note ?? this.note,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      completedTransaction:
          clearTransaction ? null : (completedTransaction ?? this.completedTransaction),
    );
  }

  double? get parsedAmount {
    final value = double.tryParse(amount.replaceAll(',', '').trim());
    if (value == null || value <= 0) return null;
    return value;
  }
}

final sendMoneyProvider =
    NotifierProvider<SendMoneyNotifier, SendMoneyState>(SendMoneyNotifier.new);

class SendMoneyNotifier extends Notifier<SendMoneyState> {
  @override
  SendMoneyState build() => const SendMoneyState();

  void selectRecipient(String recipientId) {
    state = state.copyWith(recipientId: recipientId);
  }

  void selectWallet(String walletId) {
    state = state.copyWith(walletId: walletId);
  }

  void setAmount(String amount) {
    state = state.copyWith(amount: amount);
  }

  void setNote(String note) {
    state = state.copyWith(note: note);
  }

  void initDefaultWallet(List<Wallet> wallets) {
    if (state.walletId != null || wallets.isEmpty) return;
    state = state.copyWith(walletId: wallets.first.id);
  }

  void reset() {
    state = const SendMoneyState();
  }

  String? validateForConfirm({required Wallet wallet}) {
    if (state.recipientId == null) return 'Select a recipient';
    if (state.walletId == null) return 'Select a wallet';
    final amount = state.parsedAmount;
    if (amount == null) return 'Enter a valid amount greater than 0';
    if (amount > wallet.balance) return 'Insufficient funds in this wallet';
    return null;
  }

  Future<Transaction> submit({
    required Recipient recipient,
    required Wallet wallet,
  }) async {
    final validationError = validateForConfirm(wallet: wallet);
    if (validationError != null) {
      throw AppException(ValidationFailure(validationError));
    }

    state = state.copyWith(isSubmitting: true);

    try {
      final transaction = await ref.read(transactionRepositoryProvider).sendMoney(
            walletId: wallet.id,
            recipientId: recipient.id,
            amount: state.parsedAmount!,
            note: state.note.trim().isEmpty ? null : state.note.trim(),
          );

      state = state.copyWith(
        isSubmitting: false,
        completedTransaction: transaction,
      );

      _invalidateFinancialData();
      return transaction;
    } on AppException {
      state = state.copyWith(isSubmitting: false);
      rethrow;
    } catch (_) {
      state = state.copyWith(isSubmitting: false);
      rethrow;
    }
  }

  void _invalidateFinancialData() {
    ref.invalidate(walletsProvider);
    ref.invalidate(totalBalanceProvider);
    ref.invalidate(transactionsProvider);
    ref.invalidate(recentTransactionsProvider);
  }
}

/// Helper to invalidate all financial providers after send money.
void invalidateFinancialProviders(WidgetRef ref) {
  ref.invalidate(walletsProvider);
  ref.invalidate(totalBalanceProvider);
  ref.invalidate(transactionsProvider);
  ref.invalidate(recentTransactionsProvider);
}
