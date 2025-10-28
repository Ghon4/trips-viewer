import '../../domain/entities/participant.dart';

class ParticipantModel extends Participant {
  const ParticipantModel({
    required super.name,
    required super.avatarUrl,
  });
  
  factory ParticipantModel.fromJson(Map<String, dynamic> json) {
    return ParticipantModel(
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'avatar_url': avatarUrl,
    };
  }
  
  factory ParticipantModel.fromEntity(Participant participant) {
    return ParticipantModel(
      name: participant.name,
      avatarUrl: participant.avatarUrl,
    );
  }
}
