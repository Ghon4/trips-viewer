import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/trip.dart';
import '../../domain/usecases/get_all_trips.dart';
import '../../domain/usecases/filter_trips.dart';

class TripsState {
  final List<Trip> trips;
  final bool isLoading;
  final String? error;
  final String? selectedFilter;
  
  const TripsState({
    this.trips = const [],
    this.isLoading = false,
    this.error,
    this.selectedFilter,
  });
  
  TripsState copyWith({
    List<Trip>? trips,
    bool? isLoading,
    String? error,
    String? selectedFilter,
  }) {
    return TripsState(
      trips: trips ?? this.trips,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      selectedFilter: selectedFilter ?? this.selectedFilter,
    );
  }
}

class TripsViewModel extends StateNotifier<TripsState> {
  final GetAllTrips _getAllTrips;
  final FilterTrips _filterTrips;
  
  TripsViewModel(this._getAllTrips, this._filterTrips) : super(const TripsState()) {
    loadTrips();
  }
  
  Future<void> loadTrips() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final trips = await _getAllTrips();
      state = state.copyWith(
        trips: trips,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
  
  Future<void> filterTrips(String? status) async {
    state = state.copyWith(isLoading: true, error: null, selectedFilter: status);
    
    try {
      final trips = await _filterTrips(status: status);
      state = state.copyWith(
        trips: trips,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
  
  void clearFilter() {
    loadTrips();
  }
  
  List<String> get availableStatuses {
    final allStatuses = state.trips.map((trip) => trip.status).toSet().toList();
    return ['All', ...allStatuses];
  }
}
