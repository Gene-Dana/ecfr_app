// This is a generated file - do not edit.
//
// Generated from ecfr/v1/monthly_ingestion.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CreateMonthlyJobRequest extends $pb.GeneratedMessage {
  factory CreateMonthlyJobRequest({
    $core.String? startMonth,
    $core.String? endMonth,
  }) {
    final result = CreateMonthlyJobRequest._();
    if (startMonth != null) result.startMonth = startMonth;
    if (endMonth != null) result.endMonth = endMonth;
    return result;
  }

  CreateMonthlyJobRequest._();

  factory CreateMonthlyJobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateMonthlyJobRequest()..mergeFromBuffer(data, registry);
  factory CreateMonthlyJobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateMonthlyJobRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateMonthlyJobRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: CreateMonthlyJobRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'startMonth')
    ..aOS(2, _omitFieldNames ? '' : 'endMonth')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateMonthlyJobRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateMonthlyJobRequest copyWith(
          void Function(CreateMonthlyJobRequest) updates) =>
      super.copyWith((message) => updates(message as CreateMonthlyJobRequest))
          as CreateMonthlyJobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateMonthlyJobRequest() / CreateMonthlyJobRequest.new instead')
  static CreateMonthlyJobRequest create() => CreateMonthlyJobRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateMonthlyJobRequest._();
  @$core.override
  CreateMonthlyJobRequest createEmptyInstance() => CreateMonthlyJobRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateMonthlyJobRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateMonthlyJobRequest>(
          CreateMonthlyJobRequest.$_createMessage);
  static CreateMonthlyJobRequest? _defaultInstance;

  /// Inclusive start month, YYYY-MM.
  @$pb.TagNumber(1)
  $core.String get startMonth => $_getSZ(0);
  @$pb.TagNumber(1)
  set startMonth($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartMonth() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartMonth() => $_clearField(1);

  /// Inclusive end month, YYYY-MM.
  @$pb.TagNumber(2)
  $core.String get endMonth => $_getSZ(1);
  @$pb.TagNumber(2)
  set endMonth($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEndMonth() => $_has(1);
  @$pb.TagNumber(2)
  void clearEndMonth() => $_clearField(2);
}

class MonthlyJobList extends $pb.GeneratedMessage {
  factory MonthlyJobList({
    $core.Iterable<MonthlyJobMessage>? items,
  }) {
    final result = MonthlyJobList._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  MonthlyJobList._();

  factory MonthlyJobList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MonthlyJobList()..mergeFromBuffer(data, registry);
  factory MonthlyJobList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MonthlyJobList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MonthlyJobList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: MonthlyJobList.$_createMessage)
    ..pPM<MonthlyJobMessage>(1, _omitFieldNames ? '' : 'items',
        subBuilder: MonthlyJobMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MonthlyJobList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MonthlyJobList copyWith(void Function(MonthlyJobList) updates) =>
      super.copyWith((message) => updates(message as MonthlyJobList))
          as MonthlyJobList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MonthlyJobList() / MonthlyJobList.new instead')
  static MonthlyJobList create() => MonthlyJobList._();
  static $pb.GeneratedMessage $_createMessage() => MonthlyJobList._();
  @$core.override
  MonthlyJobList createEmptyInstance() => MonthlyJobList._();
  @$core.pragma('dart2js:noInline')
  static MonthlyJobList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MonthlyJobList>(
          MonthlyJobList.$_createMessage);
  static MonthlyJobList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MonthlyJobMessage> get items => $_getList(0);
}

class MonthlyJobMessage extends $pb.GeneratedMessage {
  factory MonthlyJobMessage({
    $core.String? id,
    $core.String? status,
    $core.String? monthStart,
    $core.String? monthEnd,
    $core.String? currentAsOf,
    $core.int? completedMonths,
    $core.String? message,
  }) {
    final result = MonthlyJobMessage._();
    if (id != null) result.id = id;
    if (status != null) result.status = status;
    if (monthStart != null) result.monthStart = monthStart;
    if (monthEnd != null) result.monthEnd = monthEnd;
    if (currentAsOf != null) result.currentAsOf = currentAsOf;
    if (completedMonths != null) result.completedMonths = completedMonths;
    if (message != null) result.message = message;
    return result;
  }

  MonthlyJobMessage._();

  factory MonthlyJobMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MonthlyJobMessage()..mergeFromBuffer(data, registry);
  factory MonthlyJobMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MonthlyJobMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MonthlyJobMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: MonthlyJobMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'status')
    ..aOS(3, _omitFieldNames ? '' : 'monthStart')
    ..aOS(4, _omitFieldNames ? '' : 'monthEnd')
    ..aOS(5, _omitFieldNames ? '' : 'currentAsOf')
    ..aI(6, _omitFieldNames ? '' : 'completedMonths')
    ..aOS(7, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MonthlyJobMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MonthlyJobMessage copyWith(void Function(MonthlyJobMessage) updates) =>
      super.copyWith((message) => updates(message as MonthlyJobMessage))
          as MonthlyJobMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MonthlyJobMessage() / MonthlyJobMessage.new instead')
  static MonthlyJobMessage create() => MonthlyJobMessage._();
  static $pb.GeneratedMessage $_createMessage() => MonthlyJobMessage._();
  @$core.override
  MonthlyJobMessage createEmptyInstance() => MonthlyJobMessage._();
  @$core.pragma('dart2js:noInline')
  static MonthlyJobMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MonthlyJobMessage>(
          MonthlyJobMessage.$_createMessage);
  static MonthlyJobMessage? _defaultInstance;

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
  $core.String get monthStart => $_getSZ(2);
  @$pb.TagNumber(3)
  set monthStart($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMonthStart() => $_has(2);
  @$pb.TagNumber(3)
  void clearMonthStart() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get monthEnd => $_getSZ(3);
  @$pb.TagNumber(4)
  set monthEnd($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMonthEnd() => $_has(3);
  @$pb.TagNumber(4)
  void clearMonthEnd() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get currentAsOf => $_getSZ(4);
  @$pb.TagNumber(5)
  set currentAsOf($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCurrentAsOf() => $_has(4);
  @$pb.TagNumber(5)
  void clearCurrentAsOf() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get completedMonths => $_getIZ(5);
  @$pb.TagNumber(6)
  set completedMonths($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCompletedMonths() => $_has(5);
  @$pb.TagNumber(6)
  void clearCompletedMonths() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get message => $_getSZ(6);
  @$pb.TagNumber(7)
  set message($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMessage() => $_has(6);
  @$pb.TagNumber(7)
  void clearMessage() => $_clearField(7);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
