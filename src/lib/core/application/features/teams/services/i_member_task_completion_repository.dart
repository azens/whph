import 'package:acore/acore.dart';
import 'package:whph/core/domain/features/teams/member_task_completion.dart';

abstract class IMemberTaskCompletionRepository implements IEntityRepository<String, MemberTaskCompletion> {
  Future<List<MemberTaskCompletion>> getCompletionsByTaskId(String taskId);
  Future<List<MemberTaskCompletion>> getCompletionsByTeamIdAndTaskId(String teamId, String taskId);
  Future<List<MemberTaskCompletion>> getCompletionsByMemberId(String memberId);
}
