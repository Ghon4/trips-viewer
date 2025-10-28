import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/trip.dart';
import 'status_badge.dart';
import 'participant_avatars.dart';

class TripCard extends StatelessWidget {
  final Trip trip;
  final VoidCallback? onTap;
  final VoidCallback? onMenuTap;
  
  const TripCard({
    super.key,
    required this.trip,
    this.onTap,
    this.onMenuTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppDimensions.tripCardBorderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section
            _buildImageSection(),
            
            // Content section
            Padding(
              padding: const EdgeInsets.all(0.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                    child: Text(
                      trip.title,
                      style: AppTextStyles.tripCardTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  
                  // Date
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          color: AppColors.dateText,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _formatDate(),
                          style: AppTextStyles.dateText,
                        ),
                      ],
                    ),
                  ),
                  
                  // Participants and tasks
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                    child: Row(
                      children: [
                        ParticipantAvatars(participants: trip.participants),
                        const Spacer(),
                        Text(
                          '${trip.unfinishedTasks} unfinished tasks',
                          style: AppTextStyles.taskCount,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildImageSection() {
    return Stack(
      children: [
        // Image
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppDimensions.tripCardBorderRadius),
            topRight: Radius.circular(AppDimensions.tripCardBorderRadius),
          ),
          child: CachedNetworkImage(
            imageUrl: trip.coverImage,
            width: double.infinity,
            height: 140,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: 140,
              color: AppColors.cardBackground,
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.accent,
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              height: 140,
              color: AppColors.cardBackground,
              child: const Icon(
                Icons.image,
                color: AppColors.secondaryText,
                size: 48,
              ),
            ),
          ),
        ),
        
        // Gradient overlay
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),
        ),
        
        // Status badge
        Positioned(
          bottom: 12,
          left: 12,
          child: StatusBadge(
            status: trip.status,
          ),
        ),
        
        // Menu button
        Positioned(
          top: 12,
          right: 12,
          child: GestureDetector(
            onTap: onMenuTap,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.more_horiz,
                color: AppColors.primaryText,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
  
  String _formatDate() {
    return DateFormatter.formatTripDuration(trip.startDate, trip.endDate);
  }
}
