import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_dimensions.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  
  const StatusBadge({
    super.key,
    required this.status,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.statusBadgeHorizontalPadding,
        vertical: AppDimensions.statusBadgeVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(AppDimensions.statusBadgeBorderRadius),
        border: Border.all(
          color: _getBorderColor(),
          width: AppDimensions.statusBadgeStrokeWidth,
        ),
      ),
      child: Text(
        status,
        style: AppTextStyles.statusBadge,
      ),
    );
  }
  
  Color _getBackgroundColor() {
    switch (status.toLowerCase()) {
      case 'pending approval':
        return AppColors.pendingApprovalBg;
      case 'ready for travel':
        return AppColors.readyForTravelBg;
      case 'proposal sent':
        return Colors.transparent;
      default:
        return Colors.transparent;
    }
  }
  
  Color _getBorderColor() {
    switch (status.toLowerCase()) {
      case 'pending approval':
        return AppColors.pendingApprovalBorder;
      case 'ready for travel':
        return AppColors.readyForTravelBorder;
      case 'proposal sent':
        return AppColors.proposalSentBorder;
      default:
        return AppColors.proposalSentBorder;
    }
  }
}
