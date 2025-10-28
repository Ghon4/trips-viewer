import 'package:flutter/material.dart';
import '../../../../core/widgets/responsive_builder.dart';
import '../../../../core/constants/app_dimensions.dart';
import 'trip_card.dart';
import '../../domain/entities/trip.dart';

class TripsGrid extends StatelessWidget {
  final List<Trip> trips;
  final Function(Trip)? onTripTap;
  final Function(Trip)? onTripMenuTap;
  
  const TripsGrid({
    super.key,
    required this.trips,
    this.onTripTap,
    this.onTripMenuTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      mobile: _buildMobileGrid(context),
      tablet: _buildTabletGrid(context),
      desktop: _buildDesktopGrid(context),
    );
  }
  
  Widget _buildMobileGrid(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.pageHorizontalMargin,
        vertical: AppDimensions.pageVerticalMargin,
      ),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: TripCard(
            trip: trips[index],
            onTap: () => onTripTap?.call(trips[index]),
            onMenuTap: () => onTripMenuTap?.call(trips[index]),
          ),
        );
      },
    );
  }
  
  Widget _buildTabletGrid(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.pageHorizontalMargin,
        vertical: AppDimensions.pageVerticalMargin,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.9,
        crossAxisSpacing: AppDimensions.gridGap,
        mainAxisSpacing: 8.0,
      ),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return TripCard(
          trip: trips[index],
          onTap: () => onTripTap?.call(trips[index]),
          onMenuTap: () => onTripMenuTap?.call(trips[index]),
        );
      },
    );
  }
  
  Widget _buildDesktopGrid(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.pageHorizontalMargin,
        vertical: AppDimensions.pageVerticalMargin,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        childAspectRatio: 0.9,
        crossAxisSpacing: AppDimensions.gridGap,
        mainAxisSpacing: 8.0,
      ),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return TripCard(
          trip: trips[index],
          onTap: () => onTripTap?.call(trips[index]),
          onMenuTap: () => onTripMenuTap?.call(trips[index]),
        );
      },
    );
  }
}
