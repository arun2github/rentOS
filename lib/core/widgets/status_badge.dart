import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum BadgeStatus { paid, due, pending, open, resolved, verified }

/// Reusable status badge for payment status, maintenance tickets, KYC, etc.
class StatusBadge extends StatelessWidget {
  final BadgeStatus status;
  final String? customText;

  const StatusBadge({super.key, required this.status, this.customText});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        customText ?? _getStatusText(),
        style: TextStyle(
          color: _getTextColor(),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _getStatusText() {
    switch (status) {
      case BadgeStatus.paid:
        return 'Paid';
      case BadgeStatus.due:
        return 'Due';
      case BadgeStatus.pending:
        return 'Pending';
      case BadgeStatus.open:
        return 'Open';
      case BadgeStatus.resolved:
        return 'Resolved';
      case BadgeStatus.verified:
        return 'Verified';
    }
  }

  Color _getBackgroundColor() {
    switch (status) {
      case BadgeStatus.paid:
      case BadgeStatus.resolved:
      case BadgeStatus.verified:
        return AppColors.success.withOpacity(0.1);
      case BadgeStatus.due:
        return AppColors.error.withOpacity(0.1);
      case BadgeStatus.pending:
      case BadgeStatus.open:
        return AppColors.warning.withOpacity(0.1);
    }
  }

  Color _getTextColor() {
    switch (status) {
      case BadgeStatus.paid:
      case BadgeStatus.resolved:
      case BadgeStatus.verified:
        return AppColors.success;
      case BadgeStatus.due:
        return AppColors.error;
      case BadgeStatus.pending:
      case BadgeStatus.open:
        return AppColors.warning;
    }
  }
}
