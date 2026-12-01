// This is a generated file - do not edit.
//
// Generated from ecfr/v1/regulation.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class RegulationList extends $pb.GeneratedMessage {
  factory RegulationList({
    $core.Iterable<$0.RegulationMessage>? items,
  }) {
    final result = RegulationList._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  RegulationList._();

  factory RegulationList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegulationList()..mergeFromBuffer(data, registry);
  factory RegulationList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegulationList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegulationList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: RegulationList.$_createMessage)
    ..pPM<$0.RegulationMessage>(1, _omitFieldNames ? '' : 'items',
        subBuilder: $0.RegulationMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegulationList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegulationList copyWith(void Function(RegulationList) updates) =>
      super.copyWith((message) => updates(message as RegulationList))
          as RegulationList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RegulationList() / RegulationList.new instead')
  static RegulationList create() => RegulationList._();
  static $pb.GeneratedMessage $_createMessage() => RegulationList._();
  @$core.override
  RegulationList createEmptyInstance() => RegulationList._();
  @$core.pragma('dart2js:noInline')
  static RegulationList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RegulationList>(
          RegulationList.$_createMessage);
  static RegulationList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.RegulationMessage> get items => $_getList(0);
}

class SectionVersionMessage extends $pb.GeneratedMessage {
  factory SectionVersionMessage({
    $core.String? id,
    $core.String? title,
    $core.String? text,
    $core.String? snapshotId,
    $core.String? part,
    $core.String? section,
    $core.int? cfrTitle,
    $core.String? regulationId,
    $core.String? contentHash,
  }) {
    final result = SectionVersionMessage._();
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (text != null) result.text = text;
    if (snapshotId != null) result.snapshotId = snapshotId;
    if (part != null) result.part = part;
    if (section != null) result.section = section;
    if (cfrTitle != null) result.cfrTitle = cfrTitle;
    if (regulationId != null) result.regulationId = regulationId;
    if (contentHash != null) result.contentHash = contentHash;
    return result;
  }

  SectionVersionMessage._();

  factory SectionVersionMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SectionVersionMessage()..mergeFromBuffer(data, registry);
  factory SectionVersionMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SectionVersionMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SectionVersionMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: SectionVersionMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..aOS(4, _omitFieldNames ? '' : 'snapshotId')
    ..aOS(5, _omitFieldNames ? '' : 'part')
    ..aOS(6, _omitFieldNames ? '' : 'section')
    ..aI(7, _omitFieldNames ? '' : 'cfrTitle')
    ..aOS(8, _omitFieldNames ? '' : 'regulationId')
    ..aOS(9, _omitFieldNames ? '' : 'contentHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SectionVersionMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SectionVersionMessage copyWith(
          void Function(SectionVersionMessage) updates) =>
      super.copyWith((message) => updates(message as SectionVersionMessage))
          as SectionVersionMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SectionVersionMessage() / SectionVersionMessage.new instead')
  static SectionVersionMessage create() => SectionVersionMessage._();
  static $pb.GeneratedMessage $_createMessage() => SectionVersionMessage._();
  @$core.override
  SectionVersionMessage createEmptyInstance() => SectionVersionMessage._();
  @$core.pragma('dart2js:noInline')
  static SectionVersionMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SectionVersionMessage>(
          SectionVersionMessage.$_createMessage);
  static SectionVersionMessage? _defaultInstance;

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
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get snapshotId => $_getSZ(3);
  @$pb.TagNumber(4)
  set snapshotId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSnapshotId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSnapshotId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get part => $_getSZ(4);
  @$pb.TagNumber(5)
  set part($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPart() => $_has(4);
  @$pb.TagNumber(5)
  void clearPart() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get section => $_getSZ(5);
  @$pb.TagNumber(6)
  set section($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSection() => $_has(5);
  @$pb.TagNumber(6)
  void clearSection() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get cfrTitle => $_getIZ(6);
  @$pb.TagNumber(7)
  set cfrTitle($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCfrTitle() => $_has(6);
  @$pb.TagNumber(7)
  void clearCfrTitle() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get regulationId => $_getSZ(7);
  @$pb.TagNumber(8)
  set regulationId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRegulationId() => $_has(7);
  @$pb.TagNumber(8)
  void clearRegulationId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get contentHash => $_getSZ(8);
  @$pb.TagNumber(9)
  set contentHash($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasContentHash() => $_has(8);
  @$pb.TagNumber(9)
  void clearContentHash() => $_clearField(9);
}

class SectionVersionList extends $pb.GeneratedMessage {
  factory SectionVersionList({
    $core.Iterable<SectionVersionMessage>? items,
  }) {
    final result = SectionVersionList._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  SectionVersionList._();

  factory SectionVersionList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SectionVersionList()..mergeFromBuffer(data, registry);
  factory SectionVersionList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SectionVersionList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SectionVersionList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: SectionVersionList.$_createMessage)
    ..pPM<SectionVersionMessage>(1, _omitFieldNames ? '' : 'items',
        subBuilder: SectionVersionMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SectionVersionList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SectionVersionList copyWith(void Function(SectionVersionList) updates) =>
      super.copyWith((message) => updates(message as SectionVersionList))
          as SectionVersionList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SectionVersionList() / SectionVersionList.new instead')
  static SectionVersionList create() => SectionVersionList._();
  static $pb.GeneratedMessage $_createMessage() => SectionVersionList._();
  @$core.override
  SectionVersionList createEmptyInstance() => SectionVersionList._();
  @$core.pragma('dart2js:noInline')
  static SectionVersionList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SectionVersionList>(
          SectionVersionList.$_createMessage);
  static SectionVersionList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SectionVersionMessage> get items => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
