import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/trip_model.dart';

abstract class TripLocalDataSource {
  Future<List<TripModel>> getAllTrips();
}

class TripLocalDataSourceImpl implements TripLocalDataSource {
  @override
  Future<List<TripModel>> getAllTrips() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/trips_mock.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> tripsJson = jsonData['trips'] as List<dynamic>;
      
      return tripsJson
          .map((tripJson) => TripModel.fromJson(tripJson as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load trips: $e');
    }
  }
}
