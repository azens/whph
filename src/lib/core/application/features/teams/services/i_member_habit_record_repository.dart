import 'package:acore/acore.dart';
import 'package:whph/core/domain/features/teams/member_habit_record.dart';

abstract class IMemberHabitRecordRepository implements IEntityRepository<String, MemberHabitRecord> {
  Future<List<MemberHabitRecord>> getRecordsByHabitId(String habitId);
  Future<List<MemberHabitRecord>> getRecordsByTeamIdAndHabitId(String teamId, String habitId);
  Future<List<MemberHabitRecord>> getRecordsByMemberId(String memberId);
}
