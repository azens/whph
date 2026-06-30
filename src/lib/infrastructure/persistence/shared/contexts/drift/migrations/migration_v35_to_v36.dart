import 'package:drift/drift.dart';
import 'package:whph/core/domain/shared/utils/logger.dart';
import 'package:whph/infrastructure/persistence/shared/contexts/drift/drift_app_context.dart';
import 'package:whph/infrastructure/persistence/shared/contexts/drift/drift_app_context.steps.dart';

Future<void> migrateV35ToV36(AppDatabase db, Migrator m, Schema36 schema) async {
  Logger.info('Migrating db from v35 to v36');

  try {
    await m.createTable(schema.teamTable);
    Logger.info('Created team_table');

    await m.createTable(schema.teamMemberTable);
    Logger.info('Created team_member_table');

    await m.createTable(schema.memberHabitRecordTable);
    Logger.info('Created member_habit_record_table');

    await m.createTable(schema.memberTaskCompletionTable);
    Logger.info('Created member_task_completion_table');

    await db.customStatement('ALTER TABLE habit_table ADD COLUMN "team_id" TEXT');
    await db.customStatement('ALTER TABLE habit_table ADD COLUMN "owner_id" TEXT');
    Logger.info('Added team_id and owner_id columns to habit_table');

    await db.customStatement('ALTER TABLE task_table ADD COLUMN "team_id" TEXT');
    await db.customStatement('ALTER TABLE task_table ADD COLUMN "owner_id" TEXT');
    Logger.info('Added team_id and owner_id columns to task_table');

    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_team_invite_code ON team_table(invite_code)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_team_member_team_id ON team_member_table(team_id)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_team_member_device_id ON team_member_table(device_id)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_mhr_team_id ON member_habit_record_table(team_id)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_mhr_member_id ON member_habit_record_table(member_id)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_mhr_habit_id ON member_habit_record_table(habit_id)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_mtc_team_id ON member_task_completion_table(team_id)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_mtc_member_id ON member_task_completion_table(member_id)');
    await db.customStatement(
        'CREATE INDEX IF NOT EXISTS idx_mtc_task_id ON member_task_completion_table(task_id)');
    Logger.info('Created indexes for team tables');

    Logger.info('Migration from v35 to v36 completed');
  } catch (e, stackTrace) {
    Logger.error(
      'Failed to migrate db from v35 to v36.',
      error: e,
      stackTrace: stackTrace,
      component: 'migration_v35_to_v36',
    );
    rethrow;
  }
}
