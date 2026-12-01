// This is a generated file - do not edit.
//
// Generated from ecfr/v1/ingestion.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class StartIngestionRequest extends $pb.GeneratedMessage {
  factory StartIngestionRequest({
    $core.String? asOf,
  }) {
    final result = StartIngestionRequest._();
    if (asOf != null) result.asOf = asOf;
    return result;
  }

  StartIngestionRequest._();

  factory StartIngestionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartIngestionRequest()..mergeFromBuffer(data, registry);
  factory StartIngestionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartIngestionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StartIngestionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: StartIngestionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'asOf')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartIngestionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartIngestionRequest copyWith(
          void Function(StartIngestionRequest) updates) =>
      super.copyWith((message) => updates(message as StartIngestionRequest))
          as StartIngestionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StartIngestionRequest() / StartIngestionRequest.new instead')
  static StartIngestionRequest create() => StartIngestionRequest._();
  static $pb.GeneratedMessage $_createMessage() => StartIngestionRequest._();
  @$core.override
  StartIngestionRequest createEmptyInstance() => StartIngestionRequest._();
  @$core.pragma('dart2js:noInline')
  static StartIngestionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartIngestionRequest>(
          StartIngestionRequest.$_createMessage);
  static StartIngestionRequest? _defaultInstance;

  /// Empty means ingest the latest available eCFR content.
  /// Otherwise, use YYYY-MM-DD for historical ingestion.
  @$pb.TagNumber(1)
  $core.String get asOf => $_getSZ(0);
  @$pb.TagNumber(1)
  set asOf($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAsOf() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsOf() => $_clearField(1);
}

class JobList extends $pb.GeneratedMessage {
  factory JobList({
    $core.Iterable<JobMessage>? items,
  }) {
    final result = JobList._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  JobList._();

  factory JobList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobList()..mergeFromBuffer(data, registry);
  factory JobList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: JobList.$_createMessage)
    ..pPM<JobMessage>(1, _omitFieldNames ? '' : 'items',
        subBuilder: JobMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobList copyWith(void Function(JobList) updates) =>
      super.copyWith((message) => updates(message as JobList)) as JobList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobList() / JobList.new instead')
  static JobList create() => JobList._();
  static $pb.GeneratedMessage $_createMessage() => JobList._();
  @$core.override
  JobList createEmptyInstance() => JobList._();
  @$core.pragma('dart2js:noInline')
  static JobList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobList>(JobList.$_createMessage);
  static JobList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<JobMessage> get items => $_getList(0);
}

class JobMessage extends $pb.GeneratedMessage {
  factory JobMessage({
    $core.String? id,
    $core.String? status,
    $core.String? createdAt,
    $core.String? snapshotId,
    $core.String? message,
  }) {
    final result = JobMessage._();
    if (id != null) result.id = id;
    if (status != null) result.status = status;
    if (createdAt != null) result.createdAt = createdAt;
    if (snapshotId != null) result.snapshotId = snapshotId;
    if (message != null) result.message = message;
    return result;
  }

  JobMessage._();

  factory JobMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobMessage()..mergeFromBuffer(data, registry);
  factory JobMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: JobMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'status')
    ..aOS(3, _omitFieldNames ? '' : 'createdAt')
    ..aOS(4, _omitFieldNames ? '' : 'snapshotId')
    ..aOS(5, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobMessage copyWith(void Function(JobMessage) updates) =>
      super.copyWith((message) => updates(message as JobMessage)) as JobMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobMessage() / JobMessage.new instead')
  static JobMessage create() => JobMessage._();
  static $pb.GeneratedMessage $_createMessage() => JobMessage._();
  @$core.override
  JobMessage createEmptyInstance() => JobMessage._();
  @$core.pragma('dart2js:noInline')
  static JobMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobMessage>(JobMessage.$_createMessage);
  static JobMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get status => $_getSZ(1);
  @$pb.TagNumber(2)
  set status($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get createdAt => $_getSZ(2);
  @$pb.TagNumber(3)
  set createdAt($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatedAt() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get snapshotId => $_getSZ(3);
  @$pb.TagNumber(4)
  set snapshotId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSnapshotId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSnapshotId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get message => $_getSZ(4);
  @$pb.TagNumber(5)
  set message($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMessage() => $_has(4);
  @$pb.TagNumber(5)
  void clearMessage() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
