import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_decorations.dart';
import '../../../../core/providers/wallet_providers.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../domain/entities/wallet.dart';
import 'wallet_detail_sheet.dart';
import 'wallet_tile.dart';

/// Renders all wallets from [walletsProvider].
class WalletList extends ConsumerWidget {
  const WalletList({super.key});

  void _openDetail(BuildContext context, Wallet wallet) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => WalletDetailSheet(wallet: wallet),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletsAsync = ref.watch(walletsProvider);

    return walletsAsync.when(
      loading: () => const AppLoadingPlaceholder(height: 240),
      error: (error, _) => AppErrorBanner(
        message: error.toString(),
        onRetry: () => ref.invalidate(walletsProvider),
      ),
      data: (wallets) {
        return Container(
          decoration: AppDecorations.flatCard(),
          child: Column(
            children: [
              for (var i = 0; i < wallets.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                WalletTile(
                  wallet: wallets[i],
                  onTap: () => _openDetail(context, wallets[i]),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
