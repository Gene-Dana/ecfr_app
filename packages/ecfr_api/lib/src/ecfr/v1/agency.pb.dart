// This is a generated file - do not edit.
//
// Generated from ecfr/v1/agency.proto.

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

class AgencyList extends $pb.GeneratedMessage {
  factory AgencyList({
    $core.Iterable<$0.AgencyMessage>? items,
  }) {
    final result = AgencyList._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  AgencyList._();

  factory AgencyList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyList()..mergeFromBuffer(data, registry);
  factory AgencyList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgencyList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgencyList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ecfr.v1'),
      createEmptyInstance: AgencyList.$_createMessage)
    ..pPM<$0.AgencyMessage>(1, _omitFieldNames ? '' : 'items',
        subBuilder: $0.AgencyMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgencyList copyWith(void Function(AgencyList) updates) =>
      super.copyWith((message) => updates(message as AgencyList)) as AgencyList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgencyList() / AgencyList.new instead')
  static AgencyList create() => AgencyList._();
  static $pb.GeneratedMessage $_createMessage() => AgencyList._();
  @$core.override
  AgencyList createEmptyInstance() => AgencyList._();
  @$core.pragma('dart2js:noInline')
  static AgencyList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgencyList>(AgencyList.$_createMessage);
  static AgencyList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.AgencyMessage> get items => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
