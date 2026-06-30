import 'package:drift/drift.dart';
import 'package:whph/core/application/features/teams/services/i_team_member_repository.dart';
import 'package:whph/core/domain/features/teams/team_member.dart';
import 'package:whph/infrastructure/persistence/shared/contexts/drift/drift_app_context.dart';
import 'package:whph/infrastructure/persistence/shared/repositories/drift/drift_base_repository.dart';

@DataClassName('TeamMemberEntry')
class TeamMemberTable extends Table {
  @override
  String get tableName => 'team_member_table';

  TextColumn get id => text()();
  TextColumn get teamId => text()();
  TextColumn get deviceId => text()();
  TextColumn get displayName => text().nullable()();
  BoolColumn get isOwner => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get joinedAt => dateTime()();
  DateTimeColumn get createdDate => dateTime()();
  DateTimeColumn get modifiedDate => dateTime().nullable()();
  DateTimeColumn get deletedDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TeamMemberRepository extends DriftBaseRepository<TeamMember, String, TeamMemberTable>
    implements ITeamMemberRepository {
  TeamMemberRepository() : super(AppDatabase.instance(), AppDatabase.instance().teamMemberTable);

  TeamMemberRepository.withDatabase(AppDatabase appDatabase) : super(appDatabase, appDatabase.teamMemberTable);

  @override
  Expression<String> getPrimaryKey(TeamMemberTable t) => t.id;

  @override
  Future<List<TeamMember>> getMembersByTeamId(String teamId) async {
    final query = select()
      ..where((t) => t.teamId.equals(teamId) & t.isActive.equals(true))
      ..orderBy([(t) => OrderingTerm.asc(t.joinedAt)]);
    final results = await query.get();
    return results.map(_mapToEntity).toList();
  }

  @override
  Future<TeamMember?> getMemberByDeviceId(String teamId, String deviceId) async {
    final query = select()
      ..where((t) =>
          t.teamId.equals(teamId) & t.deviceId.equals(deviceId) & t.isActive.equals(true));
    final result = await query.getSingleOrNull();
    return result != null ? _mapToEntity(result) : null;
  }

  TeamMember _mapToEntity(TeamMemberEntry entry) {
    return TeamMember(
      id: entry.id,
      createdDate: entry.createdDate,
      modifiedDate: entry.modifiedDate,
      deletedDate: entry.deletedDate,
      teamId: entry.teamId,
      deviceId: entry.deviceId,
      displayName: entry.displayName,
      isOwner: entry.isOwner,
      isActive: entry.isActive,
      joinedAt: entry.joinedAt,
    );
  }
}
