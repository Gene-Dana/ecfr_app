import 'package:ecfr_api/ecfr_api.dart' as api;
import 'package:grpc/grpc_or_grpcweb.dart';

import 'ecfr_config.dart';
import 'ecfr_exception.dart';
import 'ecfr_repository.dart';
import 'models.dart';

class GrpcEcfrRepository implements EcfrRepository {
  GrpcEcfrRepository._(this._channel, this._config)
    : _snapshots = api.SnapshotServiceClient(_channel),
      _agencies = api.AgencyServiceClient(_channel),
      _regulations = api.RegulationServiceClient(_channel),
      _analytics = api.AnalyticsServiceClient(_channel),
      _history = api.HistoryServiceClient(_channel),
      _integrity = api.IntegrityServiceClient(_channel),

      _ingestion = api.IngestionServiceClient(_channel),
      _monthlyIngestion = api.MonthlyIngestionServiceClient(_channel);

  final GrpcOrGrpcWebClientChannel _channel;
  final EcfrConfig _config;

  final api.SnapshotServiceClient _snapshots;
  final api.AgencyServiceClient _agencies;
  final api.RegulationServiceClient _regulations;
  final api.AnalyticsServiceClient _analytics;
  final api.HistoryServiceClient _history;
  final api.IntegrityServiceClient _integrity;
  final api.IngestionServiceClient _ingestion;
  final api.MonthlyIngestionServiceClient _monthlyIngestion;

  CallOptions get _options => CallOptions(timeout: _config.requestTimeout);

  static Future<GrpcEcfrRepository> connect({
    required EcfrConfig config,
  }) async {
    final channel = GrpcOrGrpcWebClientChannel.toSeparatePorts(
      host: config.host,
      grpcPort: config.port,
      grpcTransportSecure: config.secure,
      grpcWebPort: config.webPort,
      grpcWebTransportSecure: config.webSecure,
    );
    final repository = GrpcEcfrRepository._(channel, config);

    try {
      await repository._snapshots.getCurrentSnapshot(
        api.Empty(),
        options: CallOptions(timeout: config.connectionTimeout),
      );
      return repository;
    } catch (_) {
      await channel.shutdown();
      rethrow;
    }
  }

  @override
  Future<Snapshot> getCurrentSnapshot() => _guard(() async {
    final response = await _snapshots.getCurrentSnapshot(
      api.Empty(),
      options: _options,
    );
    return _snapshotFromApi(response);
  });

  @override
  Future<List<Snapshot>> getSnapshots({int limit = 50, int offset = 0}) =>
      _guard(() async {
        final response = await _snapshots.listSnapshots(
          api.PageRequest(limit: limit, offset: offset),
          options: _options,
        );
        return response.items.map(_snapshotFromApi).toList();
      });

  @override
  Future<Snapshot> getSnapshot(String id) => _guard(() async {
    final response = await _snapshots.getSnapshot(
      api.IdRequest(id: id),
      options: _options,
    );
    return _snapshotFromApi(response);
  });

  @override
  Future<List<Agency>> getAgencies({
    required String snapshotId,
    int limit = 100,
    int offset = 0,
  }) => _guard(() async {
    final response = await _agencies.listAgencies(
      api.PageRequest(limit: limit, offset: offset, snapshotId: snapshotId),
      options: _options,
    );
    return response.items.map(_agencyFromApi).toList();
  });

  @override
  Future<Agency> getAgency({required String id, required String snapshotId}) =>
      _guard(() async {
        final response = await _agencies.getAgency(
          api.IdRequest(id: id, snapshotId: snapshotId),
          options: _options,
        );
        return _agencyFromApi(response);
      });

  @override
  Future<List<Regulation>> getRegulations({
    required String snapshotId,
    int limit = 100,
    int offset = 0,
  }) => _guard(() async {
    final response = await _regulations.listRegulations(
      api.PageRequest(limit: limit, offset: offset, snapshotId: snapshotId),
      options: _options,
    );
    return response.items.map(_regulationFromApi).toList();
  });

  @override
  Future<Regulation> getRegulation({
    required String id,
    required String snapshotId,
  }) => _guard(() async {
    final response = await _regulations.getRegulation(
      api.IdRequest(id: id, snapshotId: snapshotId),
      options: _options,
    );
    return _regulationFromApi(response);
  });

  @override
  Future<List<SectionVersion>> getSections({
    required String regulationId,
    required String snapshotId,
  }) => _guard(() async {
    final response = await _regulations.listSectionVersions(
      api.IdRequest(id: regulationId, snapshotId: snapshotId),
      options: _options,
    );
    return response.items.map(_sectionFromApi).toList();
  });

  @override
  Future<AgencyMetrics> getAgencyMetrics({
    required String agencyId,
    required String snapshotId,
  }) => _guard(() async {
    final response = await _analytics.getAgencyMetrics(
      api.IdRequest(id: agencyId, snapshotId: snapshotId),
      options: _options,
    );
    return AgencyMetrics(
      agencyId: response.agencyId,
      snapshotId: response.snapshotId,
      sectionCount: response.sectionCount.toInt(),
      wordCount: response.wordCount.toInt(),
      changeCount: response.changeCount.toInt(),
      coverage: response.coverage,
    );
  });

  @override
  Future<AgencyHistory> getAgencyHistory({required String agencyId}) =>
      _guard(() async {
        final response = await _history.getAgencyHistory(
          api.IdRequest(id: agencyId),
          options: _options,
        );
        return AgencyHistory(
          agencyId: response.agencyId,
          points: response.points
              .map(
                (point) => AgencyHistoryPoint(
                  snapshotId: point.snapshotId,
                  date: DateTime.parse(point.date),
                  sectionCount: point.sectionCount.toInt(),
                  wordCount: point.wordCount.toInt(),
                ),
              )
              .toList(),
        );
      });

  @override
  Future<AgencyIntegrity> getAgencyIntegrity({
    required String agencyId,
    required String snapshotId,
  }) => _guard(() async {
    final response = await _integrity.getAgencyIntegrity(
      api.IdRequest(id: agencyId, snapshotId: snapshotId),
      options: _options,
    );
    return AgencyIntegrity(
      agencyId: agencyId,
      snapshotId: response.snapshotId,
      valid: response.valid,
      expectedHash: response.expectedHash,
      actualHash: response.actualHash,
      details: response.details,
    );
  });

  @override
  Future<List<IngestionJob>> getIngestionJobs({
    int limit = 50,
    int offset = 0,
  }) => _guard(() async {
    final response = await _ingestion.listJobs(
      api.PageRequest(limit: limit, offset: offset),
      options: _options,
    );
    return response.items.map(_jobFromApi).toList();
  });

  @override
  Future<IngestionJob> getIngestionJob(String id) => _guard(() async {
    final response = await _ingestion.getJob(
      api.IdRequest(id: id),
      options: _options,
    );
    return _jobFromApi(response);
  });
  @override
  Future<IngestionJob> startIngestion() => _guard(() async {
    final response = await _ingestion.startIngestion(
      api.StartIngestionRequest(),
      options: _options,
    );
    return _jobFromApi(response);
  });

  @override
  Future<MonthlyIngestionJob> createMonthlyJob({
    required DateTime startMonth,
    required DateTime endMonth,
  }) => _guard(() async {
    final response = await _monthlyIngestion.createJob(
      api.CreateMonthlyJobRequest(
        startMonth: _formatMonth(startMonth),
        endMonth: _formatMonth(endMonth),
      ),
      options: _options,
    );
    return _monthlyJobFromApi(response);
  });

  @override
  Future<List<MonthlyIngestionJob>> getMonthlyJobs({
    int limit = 50,
    int offset = 0,
  }) => _guard(() async {
    final response = await _monthlyIngestion.listJobs(
      api.PageRequest(limit: limit, offset: offset),
      options: _options,
    );
    return response.items.map(_monthlyJobFromApi).toList();
  });

  @override
  Future<MonthlyIngestionJob> getMonthlyJob(String id) =>
      _monthlyJobAction(id, _monthlyIngestion.getJob);

  @override
  Future<MonthlyIngestionJob> pauseMonthlyJob(String id) =>
      _monthlyJobAction(id, _monthlyIngestion.pauseJob);

  @override
  Future<MonthlyIngestionJob> resumeMonthlyJob(String id) =>
      _monthlyJobAction(id, _monthlyIngestion.resumeJob);

  @override
  Future<MonthlyIngestionJob> cancelMonthlyJob(String id) =>
      _monthlyJobAction(id, _monthlyIngestion.cancelJob);

  Future<MonthlyIngestionJob> _monthlyJobAction(
    String id,
    Future<api.MonthlyJobMessage> Function(
      api.IdRequest, {
      CallOptions? options,
    })
    action,
  ) => _guard(() async {
    final response = await action(api.IdRequest(id: id), options: _options);
    return _monthlyJobFromApi(response);
  });

  // Protobuf-to-model conversion stays inside this repository.
  Snapshot _snapshotFromApi(api.SnapshotMessage response) => Snapshot(
    id: response.id,
    createdAt: DateTime.parse(response.createdAt),
    asOf: response.asOf.isEmpty ? null : DateTime.parse(response.asOf),
    publishedAt: response.publishedAt.isEmpty
        ? null
        : DateTime.parse(response.publishedAt),
    status: switch (response.status.toLowerCase()) {
      'staging' => SnapshotStatus.staging,
      'published' => SnapshotStatus.published,
      'failed' => SnapshotStatus.failed,
      _ => SnapshotStatus.unknown,
    },
    contentHash: response.contentHash,
    recordCount: response.recordCount.toInt(),
    error: response.error.isEmpty ? null : response.error,
  );

  Agency _agencyFromApi(api.AgencyMessage response) => Agency(
    id: response.id,
    name: response.name,
    shortName: response.shortName,
    slug: response.slug,
    description: response.description,
  );

  Regulation _regulationFromApi(api.RegulationMessage response) => Regulation(
    id: response.id,
    title: response.title,
    chapter: response.chapter,
    subtitle: response.subtitle,
    agencyId: response.agencyId,
  );

  SectionVersion _sectionFromApi(api.SectionVersionMessage response) =>
      SectionVersion(
        id: response.id,
        title: response.title,
        text: response.text,
        snapshotId: response.snapshotId,
        part: response.part,
        section: response.section,
        cfrTitle: response.cfrTitle,
        regulationId: response.regulationId,
        contentHash: response.contentHash,
      );

  IngestionJob _jobFromApi(api.JobMessage response) => IngestionJob(
    id: response.id,
    status: response.status,
    createdAt: DateTime.parse(response.createdAt),
    snapshotId: response.snapshotId.isEmpty ? null : response.snapshotId,
    message: response.message,
  );

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on GrpcError catch (error) {
      throw EcfrException(
        type: switch (error.code) {
          StatusCode.unavailable => EcfrErrorType.unavailable,
          StatusCode.notFound => EcfrErrorType.notFound,
          StatusCode.unauthenticated => EcfrErrorType.unauthenticated,
          StatusCode.permissionDenied => EcfrErrorType.permissionDenied,
          StatusCode.deadlineExceeded => EcfrErrorType.deadlineExceeded,
          StatusCode.invalidArgument => EcfrErrorType.invalidArgument,
          StatusCode.failedPrecondition => EcfrErrorType.failedPrecondition,
          StatusCode.internal => EcfrErrorType.internal,
          _ => EcfrErrorType.unknown,
        },
        message: error.message ?? 'An unknown gRPC error occurred.',
      );
    }
  }

  @override
  Future<void> close() => _channel.shutdown();
}

String _formatMonth(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}';

MonthlyIngestionJob _monthlyJobFromApi(api.MonthlyJobMessage response) =>
    MonthlyIngestionJob(
      id: response.id,
      status: response.status,
      monthStart: DateTime.parse(response.monthStart),
      monthEnd: DateTime.parse(response.monthEnd),
      currentAsOf: response.currentAsOf.isEmpty
          ? null
          : DateTime.parse(response.currentAsOf),
      completedMonths: response.completedMonths,
      message: response.message,
    );
