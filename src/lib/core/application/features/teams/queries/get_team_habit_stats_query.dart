import 'package:mediatr/mediatr.dart';
import 'package:whph/core/application/features/teams/services/i_member_habit_record_repository.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';
import 'package:whph/core/domain/features/teams/member_habit_record.dart';

class GetTeamHabitStatsQuery implements IRequest<GetTeamHabitStatsQueryResponse> {
  final String teamId;
  final String habitId;

  GetTeamHabitStatsQuery({
    required this.teamId,
    required this.habitId,
  });
}

class GetTeamHabitStatsQueryResponse {
  final int totalMembers;
  final int completedToday;
  final int completedThisWeek;
  final Map<String, MemberHabitRecord> todayRecords;

  GetTeamHabitStatsQueryResponse({
    required this.totalMembers,
    required this.completedToday,
    required this.completedThisWeek,
    required this.todayRecords,
  });
}

class GetTeamHabitStatsQueryHandler implements IRequestHandler<GetTeamHabitStatsQuery, GetTeamHabitStatsQueryResponse> {
  final ITeamMemberRepository _teamMemberRepository;
  final IMemberHabitRecordRepository _memberHabitRecordRepository;

  GetTeamHabitStatsQueryHandler({
    required ITeamMemberRepository teamMemberRepository,
    required IMemberHabitRecordRepository memberHabitRecordRepository,
  })  : _teamMemberRepository = teamMemberRepository,
        _memberHabitRecordRepository = memberHabitRecordRepository;

  @override
  Future<GetTeamHabitStatsQueryResponse> call(GetTeamHabitStatsQuery request) async {
    final members = await _teamMemberRepository.getMembersByTeamId(request.teamId);
    final records = await _memberHabitRecordRepository.getRecordsByHabitId(request.habitId);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekStart = today.subtract(Duration(days: today.weekday - 1));

    final todayRecordsMap = <String, MemberHabitRecord>{};
    final todayRecords = records.where((r) {
      final recordDate = DateTime(r.occurredAt.year, r.occurredAt.month, r.occurredAt.day);
      return recordDate.isAtSameMomentAs(today);
    }).toList();

    for (final record in todayRecords) {
      todayRecordsMap[record.memberId] = record;
    }

    final completedToday = todayRecords.length;
    final completedThisWeek = records.where((r) {
      final recordDate = DateTime(r.occurredAt.year, r.occurredAt.month, r.occurredAt.day);
      return recordDate.isAfter(weekStart.subtract(const Duration(days: 1))) &&
          recordDate.isBefore(today.add(const Duration(days: 1)));
    }).length;

    return GetTeamHabitStatsQueryResponse(
      totalMembers: members.length,
      completedToday: completedToday,
      completedThisWeek: completedThisWeek,
      todayRecords: todayRecordsMap,
    );
  }
}
