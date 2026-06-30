import 'package:dart_json_mapper/dart_json_mapper.dart';
import 'package:acore/acore.dart';
import 'package:whph/core/domain/features/habits/habit_record_status.dart';

@jsonSerializable
class MemberHabitRecord extends BaseEntity<String> {
  String teamId;
  String memberId;
  String habitId;
  DateTime occurredAt;
  HabitRecordStatus status;
  String? note;

  MemberHabitRecord({
    required super.id,
    required super.createdDate,
    super.modifiedDate,
    super.deletedDate,
    required this.teamId,
    required this.memberId,
    required this.habitId,
    required this.occurredAt,
    this.status = HabitRecordStatus.complete,
    this.note,
  });

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'teamId': teamId,
        'memberId': memberId,
        'habitId': habitId,
        'occurredAt': occurredAt.toIso8601String(),
        'status': status.value,
        'note': note,
      };

  factory MemberHabitRecord.fromJson(Map<String, dynamic> json) {
    final dynamic statusValue = json['status'];
    HabitRecordStatus status = HabitRecordStatus.complete;

    if (statusValue is int) {
      if (statusValue >= 0 && statusValue < HabitRecordStatus.values.length) {
        status = HabitRecordStatus.values[statusValue];
      }
    } else if (statusValue is String) {
      status = HabitRecordStatus.fromString(statusValue);
    }

    return MemberHabitRecord(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['createdDate'] as String),
      modifiedDate: json['modifiedDate'] != null ? DateTime.parse(json['modifiedDate'] as String) : null,
      deletedDate: json['deletedDate'] != null ? DateTime.parse(json['deletedDate'] as String) : null,
      teamId: json['teamId'] as String,
      memberId: json['memberId'] as String,
      habitId: json['habitId'] as String,
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      status: status,
      note: json['note'] as String?,
    );
  }
}
