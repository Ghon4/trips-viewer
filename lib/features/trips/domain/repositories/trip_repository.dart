import '../entities/trip.dart';

abstract class TripRepository {
  Future<List<Trip>> getAllTrips();
  Future<List<Trip>> getTripsByStatus(String status);
}
