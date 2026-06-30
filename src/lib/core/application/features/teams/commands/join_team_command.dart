import 'package:mediatr/mediatr.dart';
import 'package:acore/acore.dart';
import 'package:whph/core/application/features/teams/services/i_team_repository.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';
import 'package:whph/core/domain/features/teams/team.dart';
import 'package:whph/core/domain/features/teams/team_member.dart';

class JoinTeamCommand implements IRequest<JoinTeamCommandResponse> {
  final String inviteCode;
  final String deviceId;
  final String? displayName;

  JoinTeamCommand({
    required this.inviteCode,
    required this.deviceId,
    this.displayName,
  });
}

class JoinTeamCommandResponse {
  final String teamId;
  final String teamName;
  final String memberId;
  final DateTime joinedAt;

  JoinTeamCommandResponse({
    required this.teamId,
    required this.teamName,
    required this.memberId,
    required this.joinedAt,
  });
}

class JoinTeamCommandHandler implements IRequestHandler<JoinTeamCommand, JoinTeamCommandResponse> {
  final ITeamRepository _teamRepository;
  final ITeamMemberRepository _teamMemberRepository;

  JoinTeamCommandHandler({
    required ITeamRepository teamRepository,
    required ITeamMemberRepository teamMemberRepository,
  })  : _teamRepository = teamRepository,
        _teamMemberRepository = teamMemberRepository;

  @override
  Future<JoinTeamCommandResponse> call(JoinTeamCommand request) async {
    final team = await _teamRepository.getByInviteCode(request.inviteCode.toUpperCase());

    if (team == null) {
      throw Exception('Team not found with invite code: ${request.inviteCode}');
    }

    final existingMember = await _teamMemberRepository.getMemberByDeviceId(team.id, request.deviceId);
    if (existingMember != null) {
      throw Exception('Already a member of this team');
    }

    final now = DateTime.now().toUtc();
    final memberId = IdHelper.generateId();

    final member = TeamMember(
      id: memberId,
      createdDate: now,
      teamId: team.id,
      deviceId: request.deviceId,
      displayName: request.displayName,
      isOwner: false,
      isActive: true,
      joinedAt: now,
    );

    await _teamMemberRepository.save(member);

    return JoinTeamCommandResponse(
      teamId: team.id,
      teamName: team.name,
      memberId: memberId,
      joinedAt: now,
    );
  }
}
