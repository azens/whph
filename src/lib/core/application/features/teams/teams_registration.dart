import 'package:mediatr/mediatr.dart';
import 'package:acore/acore.dart';
import 'package:whph/core/application/features/teams/commands/create_team_command.dart';
import 'package:whph/core/application/features/teams/commands/join_team_command.dart';
import 'package:whph/core/application/features/teams/commands/leave_team_command.dart';
import 'package:whph/core/application/features/teams/commands/record_member_habit_command.dart';
import 'package:whph/core/application/features/teams/commands/record_member_task_completion_command.dart';
import 'package:whph/core/application/features/teams/queries/get_teams_query.dart';
import 'package:whph/core/application/features/teams/queries/get_team_members_query.dart';
import 'package:whph/core/application/features/teams/queries/get_team_habit_stats_query.dart';
import 'package:whph/core/application/features/teams/services/i_team_repository.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';
import 'package:whph/core/application/features/teams/services/i_member_habit_record_repository.dart';
import 'package:whph/core/application/features/teams/services/i_member_task_completion_repository.dart';

void registerTeamsFeature(
  IContainer container,
  Mediator mediator,
  ITeamRepository teamRepository,
  ITeamMemberRepository teamMemberRepository,
  IMemberHabitRecordRepository memberHabitRecordRepository,
  IMemberTaskCompletionRepository memberTaskCompletionRepository,
) {
  mediator
    ..registerHandler<CreateTeamCommand, CreateTeamCommandResponse, CreateTeamCommandHandler>(
      () => CreateTeamCommandHandler(
        teamRepository: teamRepository,
        teamMemberRepository: teamMemberRepository,
      ),
    )
    ..registerHandler<JoinTeamCommand, JoinTeamCommandResponse, JoinTeamCommandHandler>(
      () => JoinTeamCommandHandler(
        teamRepository: teamRepository,
        teamMemberRepository: teamMemberRepository,
      ),
    )
    ..registerHandler<LeaveTeamCommand, LeaveTeamCommandResponse, LeaveTeamCommandHandler>(
      () => LeaveTeamCommandHandler(
        teamMemberRepository: teamMemberRepository,
      ),
    )
    ..registerHandler<RecordMemberHabitCommand, RecordMemberHabitCommandResponse,
        RecordMemberHabitCommandHandler>(
      () => RecordMemberHabitCommandHandler(
        memberHabitRecordRepository: memberHabitRecordRepository,
      ),
    )
    ..registerHandler<RecordMemberTaskCompletionCommand, RecordMemberTaskCompletionCommandResponse,
        RecordMemberTaskCompletionCommandHandler>(
      () => RecordMemberTaskCompletionCommandHandler(
        memberTaskCompletionRepository: memberTaskCompletionRepository,
      ),
    )
    ..registerHandler<GetTeamsQuery, GetTeamsQueryResponse, GetTeamsQueryHandler>(
      () => GetTeamsQueryHandler(
        teamRepository: teamRepository,
        teamMemberRepository: teamMemberRepository,
      ),
    )
    ..registerHandler<GetTeamMembersQuery, GetTeamMembersQueryResponse, GetTeamMembersQueryHandler>(
      () => GetTeamMembersQueryHandler(
        teamRepository: teamRepository,
        teamMemberRepository: teamMemberRepository,
      ),
    )
    ..registerHandler<GetTeamHabitStatsQuery, GetTeamHabitStatsQueryResponse,
        GetTeamHabitStatsQueryHandler>(
      () => GetTeamHabitStatsQueryHandler(
        teamMemberRepository: teamMemberRepository,
        memberHabitRecordRepository: memberHabitRecordRepository,
      ),
    );
}
