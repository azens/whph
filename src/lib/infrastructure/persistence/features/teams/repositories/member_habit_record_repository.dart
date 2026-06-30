import 'package:drift/drift.dart';
import 'package:whph/core/application/features/teams/services/i_member_habit_record_repository.dart';
import 'package:whph/core/domain/features/teams/member_habit_record.dart';
import 'package:whph/core/domain/features/habits/habit_record_status.dart';
import 'package:whph/infrastructure/persistence/shared/contexts/drift/drift_app_context.dart';
import 'package:whph/infrastructure/persistence/shared/repositories/drift/drift_base_repository.dart';

@DataClassName('MemberHabitRecordEntry')
class MemberHabitRecordTable extends Table {
  @override
  String get tableName => 'member_habit_record_table';

  TextColumn get id => text()();
  TextColumn get teamId => text()();
  TextColumn get memberId => text()();
  TextColumn get habitId => text()();
  DateTimeColumn get occurredAt => dateTime()();
  IntColumn get status => intEnum<HabitRecordStatus>().withDefault(const Constant(0))();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdDate => dateTime()();
  DateTimeColumn get modifiedDate => dateTime().nullable()();
  DateTimeColumn get deletedDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class MemberHabitRecordRepository extends DriftBaseRepository<MemberHabitRecord, String, MemberHabitRecordTable>
    implements IMemberHabitRecordRepository {
  MemberHabitRecordRepository() : super(AppDatabase.instance(), AppDatabase.instance().memberHabitRecordTable);

  MemberHabitRecordRepository.withDatabase(AppDatabase appDatabase)
      : super(appDatabase, appDatabase.memberHabitRecordTable);

  @override
  Expression<String> getPrimaryKey(MemberHabitRecordTable t) => t.id;

  @override
  Future<List<MemberHabitRecord>> getRecordsByHabitId(String habitId) async {
    final query = select()
      ..where((t) => t.habitId.equals(habitId))
      ..orderBy([(t) => OrderingTerm.desc(t.occurredAt)]);
    final results = await query.get();
    return results.map(_mapToEntity).toList();
  }

  @override
  Future<List<MemberHabitRecord>> getRecordsByTeamId(String teamId) async {
    final query = select()
      ..where((t) => t.teamId.equals(teamId))
      ..orderBy([(t) => OrderingTerm.desc(t.occurredAt)]);
    final results = await query.get();
    return results.map(_mapToEntity).toList();
  }

  @override
  Future<Map<String, int>> getCompletionStatsByHabitId(String habitId) async {
    final records = await getRecordsByHabitId(habitId);
    final stats = <String, int>{};
    for (final record in records) {
      final key = '${record.memberId}_${record.occurredAt.year}_${record.occurredAt.month}_${record.occurredAt.day}';
      stats[key] = (stats[key] ?? 0) + 1;
    }
    return stats;
  }

  MemberHabitRecord _mapToEntity(MemberHabitRecordEntry entry) {
    return MemberHabitRecord(
      id: entry.id,
      createdDate: entry.createdDate,
      modifiedDate: entry.modifiedDate,
      deletedDate: entry.deletedDate,
      teamId: entry.teamId,
      memberId: entry.memberId,
      habitId: entry.habitId,
      occurredAt: entry.occurredAt,
      status: entry.status,
      note: entry.note,
    );
  }
}
