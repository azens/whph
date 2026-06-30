import 'package:mediatr/mediatr.dart';
import 'package:acore/acore.dart';
import 'package:whph/core/application/features/teams/services/i_member_habit_record_repository.dart';
import 'package:whph/core/domain/features/teams/member_habit_record.dart';
import 'package:whph/core/domain/features/habits/habit_record_status.dart';

class RecordMemberHabitCommand implements IRequest<RecordMemberHabitCommandResponse> {
  final String teamId;
  final String memberId;
  final String habitId;
  final DateTime occurredAt;
  final HabitRecordStatus status;
  final String? note;

  RecordMemberHabitCommand({
    required this.teamId,
    required this.memberId,
    required this.habitId,
    required this.occurredAt,
    this.status = HabitRecordStatus.complete,
    this.note,
  });
}

class RecordMemberHabitCommandResponse {
  final String id;
  final DateTime createdDate;

  RecordMemberHabitCommandResponse({
    required this.id,
    required this.createdDate,
  });
}

class RecordMemberHabitCommandHandler
    implements IRequestHandler<RecordMemberHabitCommand, RecordMemberHabitCommandResponse> {
  final IMemberHabitRecordRepository _memberHabitRecordRepository;

  RecordMemberHabitCommandHandler({required IMemberHabitRecordRepository memberHabitRecordRepository})
      : _memberHabitRecordRepository = memberHabitRecordRepository;

  @override
  Future<RecordMemberHabitCommandResponse> call(RecordMemberHabitCommand request) async {
    final now = DateTime.now().toUtc();
    final id = IdHelper.generateId();

    final record = MemberHabitRecord(
      id: id,
      createdDate: now,
      teamId: request.teamId,
      memberId: request.memberId,
      habitId: request.habitId,
      occurredAt: DateTimeHelper.toUtcDateTime(request.occurredAt),
      status: request.status,
      note: request.note,
    );

    await _memberHabitRecordRepository.save(record);

    return RecordMemberHabitCommandResponse(
      id: id,
      createdDate: now,
    );
  }
}
