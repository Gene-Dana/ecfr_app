import 'package:ecfr_repository/ecfr_repository.dart';

abstract interface class EcfrDataSource {
  Future<List<Agency>> getAgencies({
    String? snapshotId,
    int limit = 100,
    int offset = 0,
  });
  Future<Agency?> getAgency(String id, {String? snapshotId});
  Future<List<Regulation>> getRegulations({
    String? snapshotId,
    String? agencyId,
    int limit = 100,
    int offset = 0,
  });
  Future<Regulation?> getRegulation(String id, {String? snapshotId});
  Future<List<Snapshot>> getSnapshots({int limit = 50, int offset = 0});
  Future<Snapshot?> getSnapshot(String id);
  Future<List<SectionVersion>> getSectionVersions({
    required String regulationId,
    String? snapshotId,
  });
  Future<List<AgencySectionAssignment>> getAgencyAssignments(
    String agencyId, {
    String? snapshotId,
  });
  Future<AgencyMetrics?> getAgencyMetric(String agencyId, {String? snapshotId});
  Future<List<AgencyMetrics>> getAgencyMetrics({String? snapshotId});
  Future<AgencyHistory> getAgencyHistory(String agencyId, {int limit = 50});
  Future<AgencyIntegrity?> getAgencyIntegrity(
    String agencyId, {
    String? snapshotId,
  });
  Future<List<IngestionJob>> getIngestionJobs({int limit = 50, int offset = 0});
  Future<IngestionJob?> getIngestionJob(String id);
}
