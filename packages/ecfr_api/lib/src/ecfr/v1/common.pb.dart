// This is a generated file - do not edit.
//
// Generated from ecfr/v1/common.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Empty extends $pb.GeneratedMessage {
  factory Empty() => Empty._();

  Empty._();

  factory Empty.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Empty()..mergeFromBuffer(data, registry);
  factory Empty.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Empty()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Empty',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: Empty.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty copyWith(void Function(Empty) updates) =>
      super.copyWith((message) => updates(message as Empty)) as Empty;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Empty() / Empty.new instead')
  static Empty create() => Empty._();
  static $pb.GeneratedMessage $_createMessage() => Empty._();
  @$core.override
  Empty createEmptyInstance() => Empty._();
  @$core.pragma('dart2js:noInline')
  static Empty getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Empty>(Empty.$_createMessage);
  static Empty? _defaultInstance;
}

class PageRequest extends $pb.GeneratedMessage {
  factory PageRequest({
    $core.int? limit,
    $core.int? offset,
    $core.String? snapshotId,
  }) {
    final result = PageRequest._();
    if (limit != null) result.limit = limit;
    if (offset != null) result.offset = offset;
    if (snapshotId != null) result.snapshotId = snapshotId;
    return result;
  }

  PageRequest._();

  factory PageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PageRequest()..mergeFromBuffer(data, registry);
  factory PageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: PageRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'limit')
    ..aI(2, _omitFieldNames ? '' : 'offset')
    ..aOS(3, _omitFieldNames ? '' : 'snapshotId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PageRequest copyWith(void Function(PageRequest) updates) =>
      super.copyWith((message) => updates(message as PageRequest))
          as PageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PageRequest() / PageRequest.new instead')
  static PageRequest create() => PageRequest._();
  static $pb.GeneratedMessage $_createMessage() => PageRequest._();
  @$core.override
  PageRequest createEmptyInstance() => PageRequest._();
  @$core.pragma('dart2js:noInline')
  static PageRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PageRequest>(
          PageRequest.$_createMessage);
  static PageRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get limit => $_getIZ(0);
  @$pb.TagNumber(1)
  set limit($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLimit() => $_has(0);
  @$pb.TagNumber(1)
  void clearLimit() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get offset => $_getIZ(1);
  @$pb.TagNumber(2)
  set offset($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get snapshotId => $_getSZ(2);
  @$pb.TagNumber(3)
  set snapshotId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSnapshotId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSnapshotId() => $_clearField(3);
}

class SnapshotRef extends $pb.GeneratedMessage {
  factory SnapshotRef({
    $core.String? snapshotId,
  }) {
    final result = SnapshotRef._();
    if (snapshotId != null) result.snapshotId = snapshotId;
    return result;
  }

  SnapshotRef._();

  factory SnapshotRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotRef()..mergeFromBuffer(data, registry);
  factory SnapshotRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotRef()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotRef',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: SnapshotRef.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'snapshotId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotRef clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotRef copyWith(void Function(SnapshotRef) updates) =>
      super.copyWith((message) => updates(message as SnapshotRef))
          as SnapshotRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotRef() / SnapshotRef.new instead')
  static SnapshotRef create() => SnapshotRef._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotRef._();
  @$core.override
  SnapshotRef createEmptyInstance() => SnapshotRef._();
  @$core.pragma('dart2js:noInline')
  static SnapshotRef getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnapshotRef>(
          SnapshotRef.$_createMessage);
  static SnapshotRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get snapshotId => $_getSZ(0);
  @$pb.TagNumber(1)
  set snapshotId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSnapshotId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSnapshotId() => $_clearField(1);
}

class SnapshotMessage extends $pb.GeneratedMessage {
  factory SnapshotMessage({
    $core.String? id,
    $core.String? status,
    $core.String? createdAt,
    $core.String? publishedAt,
    $core.String? contentHash,
    $fixnum.Int64? recordCount,
    $core.String? error,
    $core.String? asOf,
  }) {
    final result = SnapshotMessage._();
    if (id != null) result.id = id;
    if (status != null) result.status = status;
    if (createdAt != null) result.createdAt = createdAt;
    if (publishedAt != null) result.publishedAt = publishedAt;
    if (contentHash != null) result.contentHash = contentHash;
    if (recordCount != null) result.recordCount = recordCount;
    if (error != null) result.error = error;
    if (asOf != null) result.asOf = asOf;
    return result;
  }

  SnapshotMessage._();

  factory SnapshotMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotMessage()..mergeFromBuffer(data, registry);
  factory SnapshotMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: SnapshotMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'status')
    ..aOS(3, _omitFieldNames ? '' : 'createdAt')
    ..aOS(4, _omitFieldNames ? '' : 'publishedAt')
    ..aOS(5, _omitFieldNames ? '' : 'contentHash')
    ..aInt64(6, _omitFieldNames ? '' : 'recordCount')
    ..aOS(7, _omitFieldNames ? '' : 'error')
    ..aOS(8, _omitFieldNames ? '' : 'asOf')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotMessage copyWith(void Function(SnapshotMessage) updates) =>
      super.copyWith((message) => updates(message as SnapshotMessage))
          as SnapshotMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotMessage() / SnapshotMessage.new instead')
  static SnapshotMessage create() => SnapshotMessage._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotMessage._();
  @$core.override
  SnapshotMessage createEmptyInstance() => SnapshotMessage._();
  @$core.pragma('dart2js:noInline')
  static SnapshotMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnapshotMessage>(
          SnapshotMessage.$_createMessage);
  static SnapshotMessage? _defaultInstance;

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
  $core.String get publishedAt => $_getSZ(3);
  @$pb.TagNumber(4)
  set publishedAt($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPublishedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearPublishedAt() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get contentHash => $_getSZ(4);
  @$pb.TagNumber(5)
  set contentHash($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContentHash() => $_has(4);
  @$pb.TagNumber(5)
  void clearContentHash() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get recordCount => $_getI64(5);
  @$pb.TagNumber(6)
  set recordCount($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRecordCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearRecordCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get error => $_getSZ(6);
  @$pb.TagNumber(7)
  set error($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasError() => $_has(6);
  @$pb.TagNumber(7)
  void clearError() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get asOf => $_getSZ(7);
  @$pb.TagNumber(8)
  set asOf($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAsOf() => $_has(7);
  @$pb.TagNumber(8)
  void clearAsOf() => $_clearField(8);
}

class AgencyMessage extends $pb.GeneratedMessage {
  factory AgencyMessage({
    $core.String? id,
    $core.String? name,
    $core.String? shortName,
    $core.String? slug,
    $core.String? description,
  }) {
    final result = AgencyMessage._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (shortName != null) result.shortName = shortName;
    if (slug != null) result.slug = slug;
    if (description != null) result.description = description;
    return result;
  }

  AgencyMessage._();

  factory AgencyMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyMessage()..mergeFromBuffer(data, registry);
  factory AgencyMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgencyMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: AgencyMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'shortName')
    ..aOS(4, _omitFieldNames ? '' : 'slug')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyMessage copyWith(void Function(AgencyMessage) updates) =>
      super.copyWith((message) => updates(message as AgencyMessage))
          as AgencyMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgencyMessage() / AgencyMessage.new instead')
  static AgencyMessage create() => AgencyMessage._();
  static $pb.GeneratedMessage $_createMessage() => AgencyMessage._();
  @$core.override
  AgencyMessage createEmptyInstance() => AgencyMessage._();
  @$core.pragma('dart2js:noInline')
  static AgencyMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AgencyMessage>(
          AgencyMessage.$_createMessage);
  static AgencyMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get shortName => $_getSZ(2);
  @$pb.TagNumber(3)
  set shortName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShortName() => $_has(2);
  @$pb.TagNumber(3)
  void clearShortName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get slug => $_getSZ(3);
  @$pb.TagNumber(4)
  set slug($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSlug() => $_has(3);
  @$pb.TagNumber(4)
  void clearSlug() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get description => $_getSZ(4);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(4);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);
}

class RegulationMessage extends $pb.GeneratedMessage {
  factory RegulationMessage({
    $core.String? id,
    $core.String? title,
    $core.String? chapter,
    $core.String? subtitle,
    $core.String? agencyId,
  }) {
    final result = RegulationMessage._();
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (chapter != null) result.chapter = chapter;
    if (subtitle != null) result.subtitle = subtitle;
    if (agencyId != null) result.agencyId = agencyId;
    return result;
  }

  RegulationMessage._();

  factory RegulationMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegulationMessage()..mergeFromBuffer(data, registry);
  factory RegulationMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegulationMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegulationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: RegulationMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'chapter')
    ..aOS(4, _omitFieldNames ? '' : 'subtitle')
    ..aOS(5, _omitFieldNames ? '' : 'agencyId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegulationMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegulationMessage copyWith(void Function(RegulationMessage) updates) =>
      super.copyWith((message) => updates(message as RegulationMessage))
          as RegulationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RegulationMessage() / RegulationMessage.new instead')
  static RegulationMessage create() => RegulationMessage._();
  static $pb.GeneratedMessage $_createMessage() => RegulationMessage._();
  @$core.override
  RegulationMessage createEmptyInstance() => RegulationMessage._();
  @$core.pragma('dart2js:noInline')
  static RegulationMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RegulationMessage>(
          RegulationMessage.$_createMessage);
  static RegulationMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get chapter => $_getSZ(2);
  @$pb.TagNumber(3)
  set chapter($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChapter() => $_has(2);
  @$pb.TagNumber(3)
  void clearChapter() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get subtitle => $_getSZ(3);
  @$pb.TagNumber(4)
  set subtitle($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSubtitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearSubtitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get agencyId => $_getSZ(4);
  @$pb.TagNumber(5)
  set agencyId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAgencyId() => $_has(4);
  @$pb.TagNumber(5)
  void clearAgencyId() => $_clearField(5);
}

class IdRequest extends $pb.GeneratedMessage {
  factory IdRequest({
    $core.String? id,
    $core.String? snapshotId,
  }) {
    final result = IdRequest._();
    if (id != null) result.id = id;
    if (snapshotId != null) result.snapshotId = snapshotId;
    return result;
  }

  IdRequest._();

  factory IdRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IdRequest()..mergeFromBuffer(data, registry);
  factory IdRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IdRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IdRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: IdRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'snapshotId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IdRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IdRequest copyWith(void Function(IdRequest) updates) =>
      super.copyWith((message) => updates(message as IdRequest)) as IdRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IdRequest() / IdRequest.new instead')
  static IdRequest create() => IdRequest._();
  static $pb.GeneratedMessage $_createMessage() => IdRequest._();
  @$core.override
  IdRequest createEmptyInstance() => IdRequest._();
  @$core.pragma('dart2js:noInline')
  static IdRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IdRequest>(IdRequest.$_createMessage);
  static IdRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get snapshotId => $_getSZ(1);
  @$pb.TagNumber(2)
  set snapshotId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSnapshotId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSnapshotId() => $_clearField(2);
}

class AgencyMetricsMessage extends $pb.GeneratedMessage {
  factory AgencyMetricsMessage({
    $core.String? agencyId,
    $core.String? snapshotId,
    $fixnum.Int64? sectionCount,
    $fixnum.Int64? wordCount,
    $fixnum.Int64? changeCount,
    $core.double? coverage,
  }) {
    final result = AgencyMetricsMessage._();
    if (agencyId != null) result.agencyId = agencyId;
    if (snapshotId != null) result.snapshotId = snapshotId;
    if (sectionCount != null) result.sectionCount = sectionCount;
    if (wordCount != null) result.wordCount = wordCount;
    if (changeCount != null) result.changeCount = changeCount;
    if (coverage != null) result.coverage = coverage;
    return result;
  }

  AgencyMetricsMessage._();

  factory AgencyMetricsMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyMetricsMessage()..mergeFromBuffer(data, registry);
  factory AgencyMetricsMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyMetricsMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgencyMetricsMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: AgencyMetricsMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'agencyId')
    ..aOS(2, _omitFieldNames ? '' : 'snapshotId')
    ..aInt64(3, _omitFieldNames ? '' : 'sectionCount')
    ..aInt64(4, _omitFieldNames ? '' : 'wordCount')
    ..aInt64(5, _omitFieldNames ? '' : 'changeCount')
    ..aD(6, _omitFieldNames ? '' : 'coverage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyMetricsMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyMetricsMessage copyWith(void Function(AgencyMetricsMessage) updates) =>
      super.copyWith((message) => updates(message as AgencyMetricsMessage))
          as AgencyMetricsMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgencyMetricsMessage() / AgencyMetricsMessage.new instead')
  static AgencyMetricsMessage create() => AgencyMetricsMessage._();
  static $pb.GeneratedMessage $_createMessage() => AgencyMetricsMessage._();
  @$core.override
  AgencyMetricsMessage createEmptyInstance() => AgencyMetricsMessage._();
  @$core.pragma('dart2js:noInline')
  static AgencyMetricsMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgencyMetricsMessage>(
          AgencyMetricsMessage.$_createMessage);
  static AgencyMetricsMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get agencyId => $_getSZ(0);
  @$pb.TagNumber(1)
  set agencyId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAgencyId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAgencyId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get snapshotId => $_getSZ(1);
  @$pb.TagNumber(2)
  set snapshotId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSnapshotId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSnapshotId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get sectionCount => $_getI64(2);
  @$pb.TagNumber(3)
  set sectionCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSectionCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearSectionCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get wordCount => $_getI64(3);
  @$pb.TagNumber(4)
  set wordCount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWordCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearWordCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get changeCount => $_getI64(4);
  @$pb.TagNumber(5)
  set changeCount($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasChangeCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearChangeCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get coverage => $_getN(5);
  @$pb.TagNumber(6)
  set coverage($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCoverage() => $_has(5);
  @$pb.TagNumber(6)
  void clearCoverage() => $_clearField(6);
}

class AgencyHistoryMessage extends $pb.GeneratedMessage {
  factory AgencyHistoryMessage({
    $core.String? agencyId,
    $core.Iterable<HistoryPoint>? points,
  }) {
    final result = AgencyHistoryMessage._();
    if (agencyId != null) result.agencyId = agencyId;
    if (points != null) result.points.addAll(points);
    return result;
  }

  AgencyHistoryMessage._();

  factory AgencyHistoryMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyHistoryMessage()..mergeFromBuffer(data, registry);
  factory AgencyHistoryMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyHistoryMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgencyHistoryMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: AgencyHistoryMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'agencyId')
    ..pPM<HistoryPoint>(2, _omitFieldNames ? '' : 'points',
        subBuilder: HistoryPoint.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyHistoryMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyHistoryMessage copyWith(void Function(AgencyHistoryMessage) updates) =>
      super.copyWith((message) => updates(message as AgencyHistoryMessage))
          as AgencyHistoryMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgencyHistoryMessage() / AgencyHistoryMessage.new instead')
  static AgencyHistoryMessage create() => AgencyHistoryMessage._();
  static $pb.GeneratedMessage $_createMessage() => AgencyHistoryMessage._();
  @$core.override
  AgencyHistoryMessage createEmptyInstance() => AgencyHistoryMessage._();
  @$core.pragma('dart2js:noInline')
  static AgencyHistoryMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgencyHistoryMessage>(
          AgencyHistoryMessage.$_createMessage);
  static AgencyHistoryMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get agencyId => $_getSZ(0);
  @$pb.TagNumber(1)
  set agencyId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAgencyId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAgencyId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<HistoryPoint> get points => $_getList(1);
}

class HistoryPoint extends $pb.GeneratedMessage {
  factory HistoryPoint({
    $core.String? snapshotId,
    $core.String? date,
    $fixnum.Int64? sectionCount,
    $fixnum.Int64? wordCount,
  }) {
    final result = HistoryPoint._();
    if (snapshotId != null) result.snapshotId = snapshotId;
    if (date != null) result.date = date;
    if (sectionCount != null) result.sectionCount = sectionCount;
    if (wordCount != null) result.wordCount = wordCount;
    return result;
  }

  HistoryPoint._();

  factory HistoryPoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryPoint()..mergeFromBuffer(data, registry);
  factory HistoryPoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryPoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryPoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: HistoryPoint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'snapshotId')
    ..aOS(2, _omitFieldNames ? '' : 'date')
    ..aInt64(3, _omitFieldNames ? '' : 'sectionCount')
    ..aInt64(4, _omitFieldNames ? '' : 'wordCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryPoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryPoint copyWith(void Function(HistoryPoint) updates) =>
      super.copyWith((message) => updates(message as HistoryPoint))
          as HistoryPoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryPoint() / HistoryPoint.new instead')
  static HistoryPoint create() => HistoryPoint._();
  static $pb.GeneratedMessage $_createMessage() => HistoryPoint._();
  @$core.override
  HistoryPoint createEmptyInstance() => HistoryPoint._();
  @$core.pragma('dart2js:noInline')
  static HistoryPoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryPoint>(
          HistoryPoint.$_createMessage);
  static HistoryPoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get snapshotId => $_getSZ(0);
  @$pb.TagNumber(1)
  set snapshotId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSnapshotId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSnapshotId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get date => $_getSZ(1);
  @$pb.TagNumber(2)
  set date($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDate() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get sectionCount => $_getI64(2);
  @$pb.TagNumber(3)
  set sectionCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSectionCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearSectionCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get wordCount => $_getI64(3);
  @$pb.TagNumber(4)
  set wordCount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWordCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearWordCount() => $_clearField(4);
}

class IntegrityMessage extends $pb.GeneratedMessage {
  factory IntegrityMessage({
    $core.String? snapshotId,
    $core.bool? valid,
    $core.String? expectedHash,
    $core.String? actualHash,
    $core.String? details,
  }) {
    final result = IntegrityMessage._();
    if (snapshotId != null) result.snapshotId = snapshotId;
    if (valid != null) result.valid = valid;
    if (expectedHash != null) result.expectedHash = expectedHash;
    if (actualHash != null) result.actualHash = actualHash;
    if (details != null) result.details = details;
    return result;
  }

  IntegrityMessage._();

  factory IntegrityMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IntegrityMessage()..mergeFromBuffer(data, registry);
  factory IntegrityMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IntegrityMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IntegrityMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: IntegrityMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'snapshotId')
    ..aOB(2, _omitFieldNames ? '' : 'valid')
    ..aOS(3, _omitFieldNames ? '' : 'expectedHash')
    ..aOS(4, _omitFieldNames ? '' : 'actualHash')
    ..aOS(5, _omitFieldNames ? '' : 'details')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IntegrityMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IntegrityMessage copyWith(void Function(IntegrityMessage) updates) =>
      super.copyWith((message) => updates(message as IntegrityMessage))
          as IntegrityMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IntegrityMessage() / IntegrityMessage.new instead')
  static IntegrityMessage create() => IntegrityMessage._();
  static $pb.GeneratedMessage $_createMessage() => IntegrityMessage._();
  @$core.override
  IntegrityMessage createEmptyInstance() => IntegrityMessage._();
  @$core.pragma('dart2js:noInline')
  static IntegrityMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IntegrityMessage>(
          IntegrityMessage.$_createMessage);
  static IntegrityMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get snapshotId => $_getSZ(0);
  @$pb.TagNumber(1)
  set snapshotId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSnapshotId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSnapshotId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get valid => $_getBF(1);
  @$pb.TagNumber(2)
  set valid($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValid() => $_has(1);
  @$pb.TagNumber(2)
  void clearValid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get expectedHash => $_getSZ(2);
  @$pb.TagNumber(3)
  set expectedHash($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpectedHash() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedHash() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get actualHash => $_getSZ(3);
  @$pb.TagNumber(4)
  set actualHash($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasActualHash() => $_has(3);
  @$pb.TagNumber(4)
  void clearActualHash() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get details => $_getSZ(4);
  @$pb.TagNumber(5)
  set details($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDetails() => $_has(4);
  @$pb.TagNumber(5)
  void clearDetails() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
