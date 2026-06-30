import 'package:drift/drift.dart';
import 'package:whph/core/application/features/teams/services/i_member_task_completion_repository.dart';
import 'package:whph/core/domain/features/teams/member_task_completion.dart';
import 'package:whph/infrastructure/persistence/shared/contexts/drift/drift_app_context.dart';
import 'package:whph/infrastructure/persistence/shared/repositories/drift/drift_base_repository.dart';

@DataClassName('MemberTaskCompletionEntry')
class MemberTaskCompletionTable extends Table {
  @override
  String get tableName => 'member_task_completion_table';

  TextColumn get id => text()();
  TextColumn get teamId => text()();
  TextColumn get memberId => text()();
  TextColumn get taskId => text()();
  DateTimeColumn get completedAt => dateTime()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdDate => dateTime()();
  DateTimeColumn get modifiedDate => dateTime().nullable()();
  DateTimeColumn get deletedDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class MemberTaskCompletionRepository extends DriftBaseRepository<MemberTaskCompletion, String, MemberTaskCompletionTable>
    implements IMemberTaskCompletionRepository {
  MemberTaskCompletionRepository() : super(AppDatabase.instance(), AppDatabase.instance().memberTaskCompletionTable);

  MemberTaskCompletionRepository.withDatabase(AppDatabase appDatabase)
      : super(appDatabase, appDatabase.memberTaskCompletionTable);

  @override
  Expression<String> getPrimaryKey(MemberTaskCompletionTable t) => t.id;

  @override
  Future<List<MemberTaskCompletion>> getCompletionsByTaskId(String taskId) async {
    final query = select()
      ..where((t) => t.taskId.equals(taskId))
      ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]);
    final results = await query.get();
    return results.map(_mapToEntity).toList();
  }

  @override
  Future<List<MemberTaskCompletion>> getCompletionsByTeamId(String teamId) async {
    final query = select()
      ..where((t) => t.teamId.equals(teamId))
      ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]);
    final results = await query.get();
    return results.map(_mapToEntity).toList();
  }

  MemberTaskCompletion _mapToEntity(MemberTaskCompletionEntry entry) {
    return MemberTaskCompletion(
      id: entry.id,
      createdDate: entry.createdDate,
      modifiedDate: entry.modifiedDate,
      deletedDate: entry.deletedDate,
      teamId: entry.teamId,
      memberId: entry.memberId,
      taskId: entry.taskId,
      completedAt: entry.completedAt,
      note: entry.note,
    );
  }
}
