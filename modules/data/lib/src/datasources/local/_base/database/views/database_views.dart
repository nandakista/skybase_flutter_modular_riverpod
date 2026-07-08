// modules/data/lib/src/datasources/local/base/database/views/database_views.dart

part of '../app_database.dart';

class DatabaseViews {
  static const String vMdUnits =
      'CREATE VIEW IF NOT EXISTS v_md_units AS SELECT * FROM master_data_units;';
  static const String vMdBaks =
      'CREATE VIEW IF NOT EXISTS v_md_baks AS SELECT * FROM master_data_baks;';
  static const String vMdWadahs =
      'CREATE VIEW IF NOT EXISTS v_md_wadahs AS SELECT * FROM master_data_wadahs;';
  static const String vMdActiveTanks =
      'CREATE VIEW IF NOT EXISTS v_md_active_tanks AS SELECT * FROM master_data_active_tanks;';
  static const String vMdFeedSchedules =
      'CREATE VIEW IF NOT EXISTS v_md_feed_schedules AS SELECT * FROM master_data_feed_schedules;';
  static const String vMdTempSchedules =
      'CREATE VIEW IF NOT EXISTS v_md_temp_schedules AS SELECT * FROM master_data_temp_schedules;';

  // Offline Mode Tables
  static const String vOffmActiveLarvaes =
      'CREATE VIEW IF NOT EXISTS v_offm_active_larvaes AS SELECT * FROM offm_active_larvaes;';
  static const String vOffmFeedLarvaes =
      'CREATE VIEW IF NOT EXISTS v_offm_feed_larvaes AS SELECT * FROM offm_feed_larvaes;';
  static const String vOffmTempLarvaes =
      'CREATE VIEW IF NOT EXISTS v_offm_temp_larvaes AS SELECT * FROM offm_temperature_larvaes;';
  static const String vOffmFeedNaupliis =
      'CREATE VIEW IF NOT EXISTS v_offm_feed_naupliis AS SELECT * FROM offm_feed_naupliis;';
  static const String vOffmTempNaupliis =
      'CREATE VIEW IF NOT EXISTS v_offm_temp_naupliis AS SELECT * FROM offm_temperature_naupliis;';

  static List<String> get allViews => [
    vMdUnits,
    vMdBaks,
    vMdWadahs,
    vMdActiveTanks,
    vMdFeedSchedules,
    vMdTempSchedules,
    vOffmActiveLarvaes,
    vOffmFeedLarvaes,
    vOffmTempLarvaes,
    vOffmFeedNaupliis,
    vOffmTempNaupliis,
  ];
}
