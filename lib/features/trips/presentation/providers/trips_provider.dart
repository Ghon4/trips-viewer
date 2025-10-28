import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/trip_local_datasource.dart';
import '../../data/repositories/trip_repository_impl.dart';
import '../../domain/usecases/get_all_trips.dart';
import '../../domain/usecases/filter_trips.dart';
import '../viewmodels/trips_viewmodel.dart';

// Data source provider
final tripLocalDataSourceProvider = Provider<TripLocalDataSource>((ref) {
  return TripLocalDataSourceImpl();
});

// Repository provider
final tripRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(tripLocalDataSourceProvider);
  return TripRepositoryImpl(localDataSource: dataSource);
});

// Use cases providers
final getAllTripsProvider = Provider<GetAllTrips>((ref) {
  final repository = ref.watch(tripRepositoryProvider);
  return GetAllTrips(repository);
});

final filterTripsProvider = Provider<FilterTrips>((ref) {
  final repository = ref.watch(tripRepositoryProvider);
  return FilterTrips(repository);
});

// ViewModel provider
final tripsViewModelProvider = StateNotifierProvider<TripsViewModel, TripsState>((ref) {
  final getAllTrips = ref.watch(getAllTripsProvider);
  final filterTrips = ref.watch(filterTripsProvider);
  return TripsViewModel(getAllTrips, filterTrips);
});

// Filter state provider
final filterStateProvider = StateProvider<String?>((ref) => null);
