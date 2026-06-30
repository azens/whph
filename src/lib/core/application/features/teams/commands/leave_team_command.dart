import 'package:mediatr/mediatr.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';

class LeaveTeamCommand implements IRequest<LeaveTeamCommandResponse> {
  final String teamId;
  final String deviceId;

  LeaveTeamCommand({
    required this.teamId,
    required this.deviceId,
  });
}

class LeaveTeamCommandResponse {
  final bool success;

  LeaveTeamCommandResponse({required this.success});
}

class LeaveTeamCommandHandler implements IRequestHandler<LeaveTeamCommand, LeaveTeamCommandResponse> {
  final ITeamMemberRepository _teamMemberRepository;

  LeaveTeamCommandHandler({required ITeamMemberRepository teamMemberRepository})
      : _teamMemberRepository = teamMemberRepository;

  @override
  Future<LeaveTeamCommandResponse> call(LeaveTeamCommand request) async {
    final member = await _teamMemberRepository.getMemberByDeviceId(request.teamId, request.deviceId);

    if (member == null) {
      throw Exception('Not a member of this team');
    }

    if (member.isOwner) {
      throw Exception('Team owner cannot leave the team. Please delete the team instead.');
    }

    await _teamMemberRepository.delete(member.id);

    return LeaveTeamCommandResponse(success: true);
  }
}
