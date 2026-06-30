import 'package:mediatr/mediatr.dart';
import 'package:acore/acore.dart';
import 'package:whph/core/application/features/teams/services/i_member_task_completion_repository.dart';
import 'package:whph/core/domain/features/teams/member_task_completion.dart';

class RecordMemberTaskCompletionCommand implements IRequest<RecordMemberTaskCompletionCommandResponse> {
  final String teamId;
  final String memberId;
  final String taskId;
  final DateTime completedAt;
  final String? note;

  RecordMemberTaskCompletionCommand({
    required this.teamId,
    required this.memberId,
    required this.taskId,
    required this.completedAt,
    this.note,
  });
}

class RecordMemberTaskCompletionCommandResponse {
  final String id;
  final DateTime createdDate;

  RecordMemberTaskCompletionCommandResponse({
    required this.id,
    required this.createdDate,
  });
}

class RecordMemberTaskCompletionCommandHandler
    implements IRequestHandler<RecordMemberTaskCompletionCommand, RecordMemberTaskCompletionCommandResponse> {
  final IMemberTaskCompletionRepository _memberTaskCompletionRepository;

  RecordMemberTaskCompletionCommandHandler({required IMemberTaskCompletionRepository memberTaskCompletionRepository})
      : _memberTaskCompletionRepository = memberTaskCompletionRepository;

  @override
  Future<RecordMemberTaskCompletionCommandResponse> call(RecordMemberTaskCompletionCommand request) async {
    final now = DateTime.now().toUtc();
    final id = IdHelper.generateId();

    final completion = MemberTaskCompletion(
      id: id,
      createdDate: now,
      teamId: request.teamId,
      memberId: request.memberId,
      taskId: request.taskId,
      completedAt: DateTimeHelper.toUtcDateTime(request.completedAt),
      note: request.note,
    );

    await _memberTaskCompletionRepository.save(completion);

    return RecordMemberTaskCompletionCommandResponse(
      id: id,
      createdDate: now,
    );
  }
}
