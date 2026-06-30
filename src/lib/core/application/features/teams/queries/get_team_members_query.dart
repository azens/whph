import 'package:mediatr/mediatr.dart';
import 'package:whph/core/application/features/teams/services/i_team_repository.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';
import 'package:whph/core/domain/features/teams/team.dart';
import 'package:whph/core/domain/features/teams/team_member.dart';

class GetTeamMembersQuery implements IRequest<GetTeamMembersQueryResponse> {
  final String teamId;

  GetTeamMembersQuery({required this.teamId});
}

class GetTeamMembersQueryResponse {
  final Team? team;
  final List<TeamMember> members;

  GetTeamMembersQueryResponse({
    this.team,
    required this.members,
  });
}

class GetTeamMembersQueryHandler implements IRequestHandler<GetTeamMembersQuery, GetTeamMembersQueryResponse> {
  final ITeamRepository _teamRepository;
  final ITeamMemberRepository _teamMemberRepository;

  GetTeamMembersQueryHandler({
    required ITeamRepository teamRepository,
    required ITeamMemberRepository teamMemberRepository,
  })  : _teamRepository = teamRepository,
        _teamMemberRepository = teamMemberRepository;

  @override
  Future<GetTeamMembersQueryResponse> call(GetTeamMembersQuery request) async {
    final teams = await _teamRepository.getTeamsByDeviceId('');
    Team? team;
    try {
      team = teams.firstWhere((t) => t.id == request.teamId);
    } catch (_) {}

    final members = await _teamMemberRepository.getMembersByTeamId(request.teamId);

    return GetTeamMembersQueryResponse(
      team: team,
      members: members,
    );
  }
}
