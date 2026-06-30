import 'package:mediatr/mediatr.dart';
import 'package:acore/acore.dart';
import 'package:whph/core/application/features/teams/services/i_team_repository.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';
import 'package:whph/core/domain/features/teams/team.dart';
import 'package:whph/core/domain/features/teams/team_member.dart';

class CreateTeamCommand implements IRequest<CreateTeamCommandResponse> {
  final String name;
  final String? description;
  final String deviceId;

  CreateTeamCommand({
    required this.name,
    this.description,
    required this.deviceId,
  });
}

class CreateTeamCommandResponse {
  final String id;
  final String inviteCode;
  final DateTime createdDate;

  CreateTeamCommandResponse({
    required this.id,
    required this.inviteCode,
    required this.createdDate,
  });
}

class CreateTeamCommandHandler implements IRequestHandler<CreateTeamCommand, CreateTeamCommandResponse> {
  final ITeamRepository _teamRepository;
  final ITeamMemberRepository _teamMemberRepository;

  CreateTeamCommandHandler({
    required ITeamRepository teamRepository,
    required ITeamMemberRepository teamMemberRepository,
  })  : _teamRepository = teamRepository,
        _teamMemberRepository = teamMemberRepository;

  @override
  Future<CreateTeamCommandResponse> call(CreateTeamCommand request) async {
    final now = DateTime.now().toUtc();
    final teamId = IdHelper.generateId();
    final memberId = IdHelper.generateId();
    final inviteCode = _generateInviteCode();

    final team = Team(
      id: teamId,
      createdDate: now,
      name: request.name,
      description: request.description,
      inviteCode: inviteCode,
      ownerDeviceId: request.deviceId,
      isActive: true,
    );

    await _teamRepository.save(team);

    final member = TeamMember(
      id: memberId,
      createdDate: now,
      teamId: teamId,
      deviceId: request.deviceId,
      isOwner: true,
      isActive: true,
      joinedAt: now,
    );

    await _teamMemberRepository.save(member);

    return CreateTeamCommandResponse(
      id: teamId,
      inviteCode: inviteCode,
      createdDate: now,
    );
  }

  String _generateInviteCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final now = DateTime.now().microsecondsSinceEpoch;
    final code = StringBuffer();
    for (var i = 0; i < 6; i++) {
      code.write(chars[(now + i * 37) % chars.length]);
    }
    return code.toString();
  }
}
