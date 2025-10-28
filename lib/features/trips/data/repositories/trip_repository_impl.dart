import '../../domain/entities/trip.dart';
import '../../domain/repositories/trip_repository.dart';
import '../datasources/trip_local_datasource.dart';

class TripRepositoryImpl implements TripRepository {
  final TripLocalDataSource localDataSource;
  
  const TripRepositoryImpl({
    required this.localDataSource,
  });
  
  @override
  Future<List<Trip>> getAllTrips() async {
    try {
      final tripModels = await localDataSource.getAllTrips();
      return tripModels;
    } catch (e) {
      throw Exception('Failed to get trips: $e');
    }
  }
  
  @override
  Future<List<Trip>> getTripsByStatus(String status) async {
    try {
      final allTrips = await getAllTrips();
      return allTrips.where((trip) => trip.status == status).toList();
    } catch (e) {
      throw Exception('Failed to filter trips by status: $e');
    }
  }
}
