import 'participant.dart';

class Trip {
  final String id;
  final String status;
  final String title;
  final String startDate;
  final String endDate;
  final List<Participant> participants;
  final int unfinishedTasks;
  final String coverImage;
  
  const Trip({
    required this.id,
    required this.status,
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.participants,
    required this.unfinishedTasks,
    required this.coverImage,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'title': title,
      'startDate': startDate,
      'endDate': endDate,
      'participants': participants.map((p) => p.toJson()).toList(),
      'unfinishedTasks': unfinishedTasks,
      'coverImage': coverImage,
    };
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Trip &&
        other.id == id &&
        other.status == status &&
        other.title == title &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.participants == participants &&
        other.unfinishedTasks == unfinishedTasks &&
        other.coverImage == coverImage;
  }
  
  @override
  int get hashCode {
    return id.hashCode ^
        status.hashCode ^
        title.hashCode ^
        startDate.hashCode ^
        endDate.hashCode ^
        participants.hashCode ^
        unfinishedTasks.hashCode ^
        coverImage.hashCode;
  }
}
