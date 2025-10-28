import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../domain/entities/participant.dart';

class ParticipantAvatars extends StatelessWidget {
  final List<Participant> participants;
  final int maxVisible;
  
  const ParticipantAvatars({
    super.key,
    required this.participants,
    this.maxVisible = 3,
  });
  
  @override
  Widget build(BuildContext context) {
    if (participants.isEmpty) return const SizedBox.shrink();
    
    final visibleParticipants = participants.take(maxVisible).toList();
    final remainingCount = participants.length - maxVisible;
    
    return SizedBox(
      width: _calculateTotalWidth(),
      height: AppDimensions.avatarSize,
      child: Stack(
        children: [
          ...visibleParticipants.asMap().entries.map((entry) {
            final index = entry.key;
            final participant = entry.value;
            return Positioned(
              left: index * (AppDimensions.avatarSize - 8),
              child: _buildAvatar(participant.avatarUrl),
            );
          }),
          if (remainingCount > 0)
            Positioned(
              left: visibleParticipants.length * (AppDimensions.avatarSize - 8),
              child: Container(
                width: AppDimensions.avatarSize,
                height: AppDimensions.avatarSize,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.accent,
                    width: AppDimensions.avatarBorderWidth,
                  ),
                ),
                child: Center(
                  child: Text(
                    '+$remainingCount',
                    style: AppTextStyles.taskCount.copyWith(
                      color: AppColors.primaryText,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
  
  double _calculateTotalWidth() {
    final visibleCount = participants.length > maxVisible ? maxVisible : participants.length;
    final overlapWidth = (visibleCount - 1) * 8; // 8px overlap between avatars
    final totalWidth = visibleCount * AppDimensions.avatarSize - overlapWidth;
    
    // Add space for the "+N" indicator if there are more participants
    if (participants.length > maxVisible) {
      return totalWidth + AppDimensions.avatarSize - 8; // -8 for overlap with last avatar
    }
    
    return totalWidth;
  }
  
  Widget _buildAvatar(String imageUrl) {
    return Container(
      width: AppDimensions.avatarSize,
      height: AppDimensions.avatarSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.avatarBorder,
          width: AppDimensions.avatarBorderWidth,
        ),
      ),
      child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            color: AppColors.cardBackground,
            child: const Icon(
              Icons.person,
              color: AppColors.secondaryText,
              size: 16,
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: AppColors.cardBackground,
            child: const Icon(
              Icons.person,
              color: AppColors.secondaryText,
              size: 16,
            ),
          ),
        ),
      ),
    );
  }
}
