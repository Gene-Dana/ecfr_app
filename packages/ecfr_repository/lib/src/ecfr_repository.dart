import 'models.dart';

abstract interface class EcfrRepository {
  Future<Snapshot> getCurrentSnapshot();
  Future<List<Snapshot>> getSnapshots({int limit = 50, int offset = 0});
  Future<Snapshot> getSnapshot(String id);

  Future<List<Agency>> getAgencies({
    required String snapshotId,
    int limit = 100,
    int offset = 0,
  });
  Future<Agency> getAgency({required String id, required String snapshotId});

  Future<List<Regulation>> getRegulations({
    required String snapshotId,
    int limit = 100,
    int offset = 0,
  });
  Future<Regulation> getRegulation({
    required String id,
    required String snapshotId,
  });

  Future<List<SectionVersion>> getSections({
    required String regulationId,
    required String snapshotId,
  });

  Future<AgencyMetrics> getAgencyMetrics({
    required String agencyId,
    required String snapshotId,
  });
  Future<AgencyHistory> getAgencyHistory({required String agencyId});
  Future<AgencyIntegrity> getAgencyIntegrity({
    required String agencyId,
    required String snapshotId,
  });

  Future<List<IngestionJob>> getIngestionJobs({int limit = 50, int offset = 0});
  Future<IngestionJob> getIngestionJob(String id);
  Future<IngestionJob> startIngestion();

  Future<MonthlyIngestionJob> createMonthlyJob({
    required DateTime startMonth,
    required DateTime endMonth,
  });

  Future<List<MonthlyIngestionJob>> getMonthlyJobs({
    int limit = 50,
    int offset = 0,
  });

  Future<MonthlyIngestionJob> getMonthlyJob(String id);
  Future<MonthlyIngestionJob> pauseMonthlyJob(String id);
  Future<MonthlyIngestionJob> resumeMonthlyJob(String id);
  Future<MonthlyIngestionJob> cancelMonthlyJob(String id);

  Future<void> close();
}
