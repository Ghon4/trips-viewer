import '../entities/trip.dart';
import '../repositories/trip_repository.dart';

class FilterTrips {
  final TripRepository repository;
  
  const FilterTrips(this.repository);
  
  Future<List<Trip>> call({String? status}) async {
    if (status == null || status.isEmpty) {
      return await repository.getAllTrips();
    }
    return await repository.getTripsByStatus(status);
  }
}
