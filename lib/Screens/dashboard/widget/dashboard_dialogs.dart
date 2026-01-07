import 'package:flutter/material.dart';

import 'approve_action_dialog.dart';


class DashboardDialogs {
  static Future<void> showApproveDialog({
    required BuildContext context,
    required String title,
    required String body,
    required VoidCallback onConfirm,
    required VoidCallback onCancel,
  }) async {
    await showGeneralDialog(
      context: context,
      pageBuilder: (_, __, ___) {
        return ApproveActionDialog(
          title: title,
          body: body,
          onConfirm: onConfirm,
          onCancel: onCancel,
        );
      },
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withValues(alpha: 0.1),
      transitionDuration: const Duration(milliseconds: 0),
    );
  }
}
