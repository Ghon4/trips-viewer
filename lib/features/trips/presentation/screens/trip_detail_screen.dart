import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/trip.dart';
import '../widgets/status_badge.dart';
import '../widgets/participant_avatars.dart';

class TripDetailScreen extends StatelessWidget {
  final Trip trip;
  
  const TripDetailScreen({
    super.key,
    required this.trip,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.primaryText,
          ),
        ),
        title: Text(
          'Trip Details',
          style: AppTextStyles.tripCardTitle,
        ),
        actions: [
          IconButton(
            onPressed: () => _showTripMenu(context),
            icon: const Icon(
              Icons.more_vert,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image
            _buildHeroImage(),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(AppDimensions.pageHorizontalMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status and title
                  Row(
                    children: [
                      StatusBadge(status: trip.status),
                      const Spacer(),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  Text(
                    trip.title,
                    style: AppTextStyles.pageTitle.copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: 16),
                  
                  // Date information
                  _buildDateSection(),
                  const SizedBox(height: 24),
                  
                  // Participants section
                  _buildParticipantsSection(),
                  const SizedBox(height: 24),
                  
                  // Tasks section
                  _buildTasksSection(),
                  const SizedBox(height: 24),
                  
                  // Additional details
                  _buildAdditionalDetails(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildHeroImage() {
    return Container(
      height: 300,
      width: double.infinity,
      child: Stack(
        children: [
          CachedNetworkImage(
            imageUrl: trip.coverImage,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: 300,
              color: AppColors.cardBackground,
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.accent,
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              height: 300,
              color: AppColors.cardBackground,
              child: const Icon(
                Icons.image,
                color: AppColors.secondaryText,
                size: 64,
              ),
            ),
          ),
          
          // Gradient overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildDateSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                color: AppColors.accent,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Trip Duration',
                style: AppTextStyles.tripCardTitle.copyWith(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            DateFormatter.formatTripDuration(trip.startDate, trip.endDate),
            style: AppTextStyles.dateText.copyWith(fontSize: 16),
          ),
        ],
      ),
    );
  }
  
  Widget _buildParticipantsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.people,
                color: AppColors.accent,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Participants (${trip.participants.length})',
                style: AppTextStyles.tripCardTitle.copyWith(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ParticipantAvatars(
            participants: trip.participants,
            maxVisible: 10,
          ),
          if (trip.participants.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: trip.participants.map((participant) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.accent.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    participant.name,
                    style: AppTextStyles.dateText.copyWith(
                      color: AppColors.accent,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
  
  Widget _buildTasksSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.task_alt,
                color: AppColors.accent,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Tasks',
                style: AppTextStyles.tripCardTitle.copyWith(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.accent,
                width: 1,
              ),
            ),
            child: Text(
              '${trip.unfinishedTasks} unfinished tasks',
              style: AppTextStyles.taskCount.copyWith(
                color: AppColors.accent,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildAdditionalDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline,
                color: AppColors.accent,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Trip Information',
                style: AppTextStyles.tripCardTitle.copyWith(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoRow('Trip ID', trip.id),
          _buildInfoRow('Status', trip.status),
          _buildInfoRow('Start Date', trip.startDate),
          _buildInfoRow('End Date', trip.endDate),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: AppTextStyles.dateText.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.dateText,
            ),
          ),
        ],
      ),
    );
  }
  
  void _showTripMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit, color: AppColors.primaryText),
              title: Text('Edit Trip', style: AppTextStyles.dateText),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement edit functionality
              },
            ),
            ListTile(
              leading: const Icon(Icons.share, color: AppColors.primaryText),
              title: Text('Share Trip', style: AppTextStyles.dateText),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement share functionality
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: Text('Delete Trip', style: AppTextStyles.dateText.copyWith(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement delete functionality
              },
            ),
          ],
        ),
      ),
    );
  }
}
