import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../providers/trips_provider.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/trips_grid.dart';
import 'trip_detail_screen.dart';

class TripsListScreen extends ConsumerStatefulWidget {
  const TripsListScreen({super.key});
  
  @override
  ConsumerState<TripsListScreen> createState() => _TripsListScreenState();
}

class _TripsListScreenState extends ConsumerState<TripsListScreen> {
  @override
  void initState() {
    super.initState();
    // Load trips when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(tripsViewModelProvider.notifier).loadTrips();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final tripsState = ref.watch(tripsViewModelProvider);
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarWidget(
        onFilterTap: _showFilterDialog,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page title with Add button
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.pageHorizontalMargin,
              vertical: AppDimensions.pageVerticalMargin,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Items',
                  style: AppTextStyles.pageTitle,
                ),
                Row(
                  children: [
                    // Filter button
                    IconButton(
                      onPressed: _showFilterDialog,
                      icon: const Icon(
                        Icons.tune,
                        color: AppColors.primaryText,
                        size: AppDimensions.iconSize,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Add a New Item button
                    ElevatedButton.icon(
                      onPressed: _showAddItemDialog,
                      icon: const Icon(
                        Icons.add,
                        color: AppColors.background,
                        size: 16,
                      ),
                      label: const Text(
                        'Add a New Item',
                        style: TextStyle(
                          color: AppColors.background,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: tripsState.isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accent,
                    ),
                  )
                : tripsState.error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: AppColors.secondaryText,
                              size: 48,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Error loading trips',
                              style: AppTextStyles.tripCardTitle,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              tripsState.error!,
                              style: AppTextStyles.dateText,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                ref.read(tripsViewModelProvider.notifier).loadTrips();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.accent,
                                foregroundColor: AppColors.background,
                              ),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : tripsState.trips.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.travel_explore,
                                  color: AppColors.secondaryText,
                                  size: 48,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No trips found',
                                  style: AppTextStyles.tripCardTitle,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Try adjusting your filters or add a new trip',
                                  style: AppTextStyles.dateText,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          )
                        : TripsGrid(
                            trips: tripsState.trips,
                            onTripTap: (trip) => _navigateToTripDetail(trip),
                            onTripMenuTap: (trip) => _showTripMenu(trip),
                          ),
          ),
        ],
      ),
    );
  }
  
  void _showFilterDialog() {
    final availableStatuses = ref.read(tripsViewModelProvider.notifier).availableStatuses;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: Text(
          'Filter Trips',
          style: AppTextStyles.tripCardTitle,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: availableStatuses.map((status) {
            return ListTile(
              title: Text(
                status,
                style: AppTextStyles.dateText,
              ),
              leading: Radio<String>(
                value: status,
                groupValue: ref.read(filterStateProvider) ?? 'All',
                onChanged: (value) {
                  setState(() {
                    ref.read(filterStateProvider.notifier).state = value;
                  });
                },
                activeColor: AppColors.accent,
              ),
              onTap: () {
                setState(() {
                  ref.read(filterStateProvider.notifier).state = status;
                });
                Navigator.pop(context);
                _applyFilter(status);
              },
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Cancel',
              style: AppTextStyles.dateText,
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _applyFilter(ref.read(filterStateProvider));
            },
            child: Text(
              'Apply',
              style: AppTextStyles.dateText.copyWith(
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  void _applyFilter(String? status) {
    if (status == null || status == 'All') {
      ref.read(tripsViewModelProvider.notifier).clearFilter();
    } else {
      ref.read(tripsViewModelProvider.notifier).filterTrips(status);
    }
  }
  
  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: Text(
          'Add New Trip',
          style: AppTextStyles.tripCardTitle,
        ),
        content: Text(
          'This feature will be implemented in the future.',
          style: AppTextStyles.dateText,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'OK',
              style: AppTextStyles.dateText.copyWith(
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  void _navigateToTripDetail(trip) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TripDetailScreen(trip: trip),
      ),
    );
  }
  
  void _showTripMenu(trip) {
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
