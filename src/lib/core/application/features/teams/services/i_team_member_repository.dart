import 'package:acore/acore.dart';
import 'package:whph/core/domain/features/teams/team_member.dart';

abstract class ITeamMemberRepository implements IEntityRepository<String, TeamMember> {
  Future<List<TeamMember>> getMembersByTeamId(String teamId);
  Future<TeamMember?> getMemberByDeviceId(String teamId, String deviceId);
}
