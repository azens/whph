import 'package:mediatr/mediatr.dart';
import 'package:whph/core/application/features/teams/services/i_team_repository.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';
import 'package:whph/core/domain/features/teams/team.dart';
import 'package:whph/core/domain/features/teams/team_member.dart';

class GetTeamsQuery implements IRequest<GetTeamsQueryResponse> {
  final String deviceId;

  GetTeamsQuery({required this.deviceId});
}

class GetTeamsQueryResponse {
  final List<Team> teams;
  final List<TeamMember> memberships;

  GetTeamsQueryResponse({
    required this.teams,
    required this.memberships,
  });
}

class GetTeamsQueryHandler implements IRequestHandler<GetTeamsQuery, GetTeamsQueryResponse> {
  final ITeamRepository _teamRepository;
  final ITeamMemberRepository _teamMemberRepository;

  GetTeamsQueryHandler({
    required ITeamRepository teamRepository,
    required ITeamMemberRepository teamMemberRepository,
  })  : _teamRepository = teamRepository,
        _teamMemberRepository = teamMemberRepository;

  @override
  Future<GetTeamsQueryResponse> call(GetTeamsQuery request) async {
    final teams = await _teamRepository.getTeamsByDeviceId(request.deviceId);

    final allMemberships = <TeamMember>[];
    for (final team in teams) {
      final members = await _teamMemberRepository.getMembersByTeamId(team.id);
      allMemberships.addAll(members);
    }

    return GetTeamsQueryResponse(
      teams: teams,
      memberships: allMemberships,
    );
  }
}
