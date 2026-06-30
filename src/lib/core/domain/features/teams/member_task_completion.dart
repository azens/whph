import 'package:dart_json_mapper/dart_json_mapper.dart';
import 'package:acore/acore.dart';

@jsonSerializable
class MemberTaskCompletion extends BaseEntity<String> {
  String teamId;
  String memberId;
  String taskId;
  DateTime completedAt;
  String? note;

  MemberTaskCompletion({
    required super.id,
    required super.createdDate,
    super.modifiedDate,
    super.deletedDate,
    required this.teamId,
    required this.memberId,
    required this.taskId,
    required this.completedAt,
    this.note,
  });

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'teamId': teamId,
        'memberId': memberId,
        'taskId': taskId,
        'completedAt': completedAt.toIso8601String(),
        'note': note,
      };

  factory MemberTaskCompletion.fromJson(Map<String, dynamic> json) {
    return MemberTaskCompletion(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['createdDate'] as String),
      modifiedDate: json['modifiedDate'] != null ? DateTime.parse(json['modifiedDate'] as String) : null,
      deletedDate: json['deletedDate'] != null ? DateTime.parse(json['deletedDate'] as String) : null,
      teamId: json['teamId'] as String,
      memberId: json['memberId'] as String,
      taskId: json['taskId'] as String,
      completedAt: DateTime.parse(json['completedAt'] as String),
      note: json['note'] as String?,
    );
  }
}
