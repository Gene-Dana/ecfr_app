import 'package:equatable/equatable.dart';

enum SnapshotStatus { staging, published, failed, unknown }

class Agency extends Equatable {
  const Agency({
    required this.id,
    required this.name,
    this.shortName = '',
    this.slug = '',
    this.description = '',
  });

  final String id;
  final String name;
  final String shortName;
  final String slug;
  final String description;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'shortName': shortName,
    'slug': slug,
    'description': description,
  };

  factory Agency.fromJson(Map<String, dynamic> json) => Agency(
    id: json['id'] as String,
    name: json['name'] as String,
    shortName: json['shortName'] as String? ?? '',
    slug: json['slug'] as String? ?? '',
    description: json['description'] as String? ?? '',
  );

  @override
  List<Object?> get props => [id, name, shortName, slug, description];
}

class Regulation extends Equatable {
  const Regulation({
    required this.id,
    required this.title,
    this.chapter = '',
    this.subtitle = '',
    this.agencyId = '',
  });

  final String id;
  final String title;
  final String chapter;
  final String subtitle;
  final String agencyId;

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'chapter': chapter,
    'subtitle': subtitle,
    'agencyId': agencyId,
  };

  @override
  List<Object?> get props => [id, title, chapter, subtitle, agencyId];
}

class SectionVersion extends Equatable {
  const SectionVersion({
    required this.id,
    required this.title,
    required this.text,
    required this.snapshotId,
    this.part = '',
    this.section = '',
    this.regulationId = '',
    this.contentHash = '',
    this.cfrTitle = 0,
    this.effectiveOn,
  });

  final String id;
  final String title;
  final String text;
  final String snapshotId;
  final String part;
  final String section;
  final String regulationId;
  final String contentHash;
  final int cfrTitle;
  final DateTime? effectiveOn;

  @override
  List<Object?> get props => [
    id,
    title,
    text,
    snapshotId,
    part,
    section,
    regulationId,
    contentHash,
    cfrTitle,
    effectiveOn,
  ];
}

class AgencySectionAssignment extends Equatable {
  const AgencySectionAssignment({
    required this.agencyId,
    required this.sectionVersionId,
    required this.snapshotId,
    this.role = '',
  });

  final String agencyId;
  final String sectionVersionId;
  final String snapshotId;
  final String role;

  @override
  List<Object?> get props => [agencyId, sectionVersionId, snapshotId, role];
}

class Snapshot extends Equatable {
  const Snapshot({
    required this.id,
    required this.createdAt,
    required this.status,
    this.asOf,
    this.source = 'ecfr',
    this.contentHash = '',
    this.publishedAt,
    this.recordCount = 0,
    this.error,
  });

  final String id;
  final String source;
  final String contentHash;
  final DateTime createdAt;
  final DateTime? asOf;
  final SnapshotStatus status;
  final DateTime? publishedAt;
  final int recordCount;
  final String? error;

  @override
  List<Object?> get props => [
    id,
    source,
    contentHash,
    createdAt,
    asOf,
    status,
    publishedAt,
    recordCount,
    error,
  ];
}

class AgencyMetrics extends Equatable {
  const AgencyMetrics({
    required this.agencyId,
    required this.snapshotId,
    this.sectionCount = 0,
    this.wordCount = 0,
    this.changeCount = 0,
    this.coverage = 0,
  });

  final String agencyId;
  final String snapshotId;
  final int sectionCount;
  final int wordCount;
  final int changeCount;
  final double coverage;

  @override
  List<Object?> get props => [
    agencyId,
    snapshotId,
    sectionCount,
    wordCount,
    changeCount,
    coverage,
  ];
}

class AgencyHistoryPoint extends Equatable {
  const AgencyHistoryPoint({
    required this.snapshotId,
    required this.date,
    required this.sectionCount,
    this.wordCount = 0,
  });

  final String snapshotId;
  final DateTime date;
  final int sectionCount;
  final int wordCount;

  @override
  List<Object?> get props => [snapshotId, date, sectionCount, wordCount];
}

class AgencyHistory extends Equatable {
  const AgencyHistory({required this.agencyId, required this.points});

  final String agencyId;
  final List<AgencyHistoryPoint> points;

  @override
  List<Object?> get props => [agencyId, points];
}

class AgencyIntegrity extends Equatable {
  const AgencyIntegrity({
    required this.snapshotId,
    required this.agencyId,
    required this.valid,
    this.expectedHash = '',
    this.actualHash = '',
    this.details = '',
  });

  final String snapshotId;
  final String agencyId;
  final bool valid;
  final String expectedHash;
  final String actualHash;
  final String details;

  @override
  List<Object?> get props => [
    snapshotId,
    agencyId,
    valid,
    expectedHash,
    actualHash,
    details,
  ];
}

class IngestionJob extends Equatable {
  const IngestionJob({
    required this.id,
    required this.status,
    required this.createdAt,
    this.snapshotId,
    this.message = '',
  });

  final String id;
  final String status;
  final String message;
  final DateTime createdAt;
  final String? snapshotId;

  @override
  List<Object?> get props => [id, status, message, createdAt, snapshotId];
}

class MonthlyIngestionJob extends Equatable {
  const MonthlyIngestionJob({
    required this.id,
    required this.status,
    required this.monthStart,
    required this.monthEnd,
    this.currentAsOf,
    this.completedMonths = 0,
    this.message = '',
  });

  final String id;
  final String status;
  final DateTime monthStart;
  final DateTime monthEnd;
  final DateTime? currentAsOf;
  final int completedMonths;
  final String message;

  bool get isRunning => status == 'running';
  bool get isPending => status == 'pending';
  bool get isPaused => status == 'paused';
  bool get isCompleted => status == 'completed';
  bool get isFailed => status == 'failed';
  bool get isCancelled => status == 'cancelled';

  @override
  List<Object?> get props => [
    id,
    status,
    monthStart,
    monthEnd,
    currentAsOf,
    completedMonths,
    message,
  ];
}
