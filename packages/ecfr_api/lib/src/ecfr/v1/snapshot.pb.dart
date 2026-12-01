// This is a generated file - do not edit.
//
// Generated from ecfr/v1/snapshot.proto.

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

class SnapshotList extends $pb.GeneratedMessage {
  factory SnapshotList({
    $core.Iterable<$0.SnapshotMessage>? items,
  }) {
    final result = SnapshotList._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  SnapshotList._();

  factory SnapshotList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotList()..mergeFromBuffer(data, registry);
  factory SnapshotList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: SnapshotList.$_createMessage)
    ..pPM<$0.SnapshotMessage>(1, _omitFieldNames ? '' : 'items',
        subBuilder: $0.SnapshotMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotList copyWith(void Function(SnapshotList) updates) =>
      super.copyWith((message) => updates(message as SnapshotList))
          as SnapshotList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotList() / SnapshotList.new instead')
  static SnapshotList create() => SnapshotList._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotList._();
  @$core.override
  SnapshotList createEmptyInstance() => SnapshotList._();
  @$core.pragma('dart2js:noInline')
  static SnapshotList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnapshotList>(
          SnapshotList.$_createMessage);
  static SnapshotList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.SnapshotMessage> get items => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
