// This is a generated file - do not edit.
//
// Generated from ecfr/v1/regulation.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use regulationListDescriptor instead')
const RegulationList$json = {
  '1': 'RegulationList',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.ecfr.v1.RegulationMessage',
      '10': 'items'
    },
  ],
};

/// Descriptor for `RegulationList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List regulationListDescriptor = $convert.base64Decode(
    'Cg5SZWd1bGF0aW9uTGlzdBIwCgVpdGVtcxgBIAMoCzIaLmVjZnIudjEuUmVndWxhdGlvbk1lc3'
    'NhZ2VSBWl0ZW1z');

@$core.Deprecated('Use sectionVersionMessageDescriptor instead')
const SectionVersionMessage$json = {
  '1': 'SectionVersionMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'snapshot_id', '3': 4, '4': 1, '5': 9, '10': 'snapshotId'},
    {'1': 'part', '3': 5, '4': 1, '5': 9, '10': 'part'},
    {'1': 'section', '3': 6, '4': 1, '5': 9, '10': 'section'},
    {'1': 'cfr_title', '3': 7, '4': 1, '5': 5, '10': 'cfrTitle'},
    {'1': 'regulation_id', '3': 8, '4': 1, '5': 9, '10': 'regulationId'},
    {'1': 'content_hash', '3': 9, '4': 1, '5': 9, '10': 'contentHash'},
  ],
};

/// Descriptor for `SectionVersionMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sectionVersionMessageDescriptor = $convert.base64Decode(
    'ChVTZWN0aW9uVmVyc2lvbk1lc3NhZ2USDgoCaWQYASABKAlSAmlkEhQKBXRpdGxlGAIgASgJUg'
    'V0aXRsZRISCgR0ZXh0GAMgASgJUgR0ZXh0Eh8KC3NuYXBzaG90X2lkGAQgASgJUgpzbmFwc2hv'
    'dElkEhIKBHBhcnQYBSABKAlSBHBhcnQSGAoHc2VjdGlvbhgGIAEoCVIHc2VjdGlvbhIbCgljZn'
    'JfdGl0bGUYByABKAVSCGNmclRpdGxlEiMKDXJlZ3VsYXRpb25faWQYCCABKAlSDHJlZ3VsYXRp'
    'b25JZBIhCgxjb250ZW50X2hhc2gYCSABKAlSC2NvbnRlbnRIYXNo');

@$core.Deprecated('Use sectionVersionListDescriptor instead')
const SectionVersionList$json = {
  '1': 'SectionVersionList',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.ecfr.v1.SectionVersionMessage',
      '10': 'items'
    },
  ],
};

/// Descriptor for `SectionVersionList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sectionVersionListDescriptor = $convert.base64Decode(
    'ChJTZWN0aW9uVmVyc2lvbkxpc3QSNAoFaXRlbXMYASADKAsyHi5lY2ZyLnYxLlNlY3Rpb25WZX'
    'JzaW9uTWVzc2FnZVIFaXRlbXM=');
