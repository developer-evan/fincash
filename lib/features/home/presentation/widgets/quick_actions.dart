import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import 'quick_action_button.dart';

/// Row of four home dashboard actions.
class QuickActions extends StatelessWidget {
  const QuickActions({
    super.key,
    required this.onSend,
    required this.onReceive,
    required this.onTopUp,
    required this.onMore,
  });

  final VoidCallback onSend;
  final VoidCallback onReceive;
  final VoidCallback onTopUp;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        QuickActionButton(
          icon: Icons.send_rounded,
          label: AppStrings.send,
          onTap: onSend,
        ),
        QuickActionButton(
          icon: Icons.call_received_rounded,
          label: AppStrings.receive,
          onTap: onReceive,
        ),
        QuickActionButton(
          icon: Icons.add_rounded,
          label: AppStrings.topUp,
          onTap: onTopUp,
        ),
        QuickActionButton(
          icon: Icons.more_horiz_rounded,
          label: AppStrings.more,
          onTap: onMore,
        ),
      ],
    );
  }
}
