import '../../domain/entities/trip.dart';
import 'participant_model.dart';

class TripModel extends Trip {
  const TripModel({
    required super.id,
    required super.status,
    required super.title,
    required super.startDate,
    required super.endDate,
    required super.participants,
    required super.unfinishedTasks,
    required super.coverImage,
  });
  
  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'] as String,
      status: json['status'] as String,
      title: json['title'] as String,
      startDate: json['dates']['start'] as String,
      endDate: json['dates']['end'] as String,
      participants: (json['participants'] as List)
          .map((participant) => ParticipantModel.fromJson(participant))
          .toList(),
      unfinishedTasks: json['unfinished_tasks'] as int,
      coverImage: json['cover_image'] as String,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'title': title,
      'dates': {
        'start': startDate,
        'end': endDate,
      },
      'participants': participants.map((p) => p.toJson()).toList(),
      'unfinished_tasks': unfinishedTasks,
      'cover_image': coverImage,
    };
  }
  
  factory TripModel.fromEntity(Trip trip) {
    return TripModel(
      id: trip.id,
      status: trip.status,
      title: trip.title,
      startDate: trip.startDate,
      endDate: trip.endDate,
      participants: trip.participants,
      unfinishedTasks: trip.unfinishedTasks,
      coverImage: trip.coverImage,
    );
  }
}
