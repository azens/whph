import 'package:drift/drift.dart';
import 'package:whph/core/application/features/teams/services/i_team_repository.dart';
import 'package:whph/core/domain/features/teams/team.dart';
import 'package:whph/infrastructure/persistence/shared/contexts/drift/drift_app_context.dart';
import 'package:whph/infrastructure/persistence/shared/repositories/drift/drift_base_repository.dart';

@DataClassName('TeamEntry')
class TeamTable extends Table {
  @override
  String get tableName => 'team_table';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get inviteCode => text().unique()();
  TextColumn get ownerDeviceId => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdDate => dateTime()();
  DateTimeColumn get modifiedDate => dateTime().nullable()();
  DateTimeColumn get deletedDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TeamRepository extends DriftBaseRepository<Team, String, TeamTable> implements ITeamRepository {
  TeamRepository() : super(AppDatabase.instance(), AppDatabase.instance().teamTable);

  TeamRepository.withDatabase(AppDatabase appDatabase) : super(appDatabase, appDatabase.teamTable);

  @override
  Expression<String> getPrimaryKey(TeamTable t) => t.id;

  @override
  Future<Team?> getByInviteCode(String code) async {
    final query = select()..where((t) => t.inviteCode.equals(code) & t.isActive.equals(true));
    final result = await query.getSingleOrNull();
    return result != null ? _mapToEntity(result) : null;
  }

  @override
  Future<List<Team>> getTeamsByDeviceId(String deviceId) async {
    final query = select()
      ..where((t) => t.ownerDeviceId.equals(deviceId) & t.isActive.equals(true))
      ..orderBy([(t) => OrderingTerm.desc(t.createdDate)]);
    final results = await query.get();
    return results.map(_mapToEntity).toList();
  }

  Team _mapToEntity(TeamEntry entry) {
    return Team(
      id: entry.id,
      createdDate: entry.createdDate,
      modifiedDate: entry.modifiedDate,
      deletedDate: entry.deletedDate,
      name: entry.name,
      description: entry.description,
      inviteCode: entry.inviteCode,
      ownerDeviceId: entry.ownerDeviceId,
      isActive: entry.isActive,
    );
  }
}
