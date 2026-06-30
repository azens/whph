import 'package:acore/acore.dart';
import 'package:whph/core/domain/features/teams/team.dart';

abstract class ITeamRepository implements IEntityRepository<String, Team> {
  Future<Team?> getByInviteCode(String inviteCode);
  Future<List<Team>> getTeamsByDeviceId(String deviceId);
  Future<Team?> getTeamById(String teamId);
}
