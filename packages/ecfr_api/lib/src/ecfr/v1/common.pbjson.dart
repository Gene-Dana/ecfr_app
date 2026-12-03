// This is a generated file - do not edit.
//
// Generated from ecfr/v1/common.proto.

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

@$core.Deprecated('Use emptyDescriptor instead')
const Empty$json = {
  '1': 'Empty',
};

/// Descriptor for `Empty`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyDescriptor =
    $convert.base64Decode('CgVFbXB0eQ==');

@$core.Deprecated('Use pageRequestDescriptor instead')
const PageRequest$json = {
  '1': 'PageRequest',
  '2': [
    {'1': 'limit', '3': 1, '4': 1, '5': 5, '10': 'limit'},
    {'1': 'offset', '3': 2, '4': 1, '5': 5, '10': 'offset'},
    {'1': 'snapshot_id', '3': 3, '4': 1, '5': 9, '10': 'snapshotId'},
  ],
};

/// Descriptor for `PageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pageRequestDescriptor = $convert.base64Decode(
    'CgtQYWdlUmVxdWVzdBIUCgVsaW1pdBgBIAEoBVIFbGltaXQSFgoGb2Zmc2V0GAIgASgFUgZvZm'
    'ZzZXQSHwoLc25hcHNob3RfaWQYAyABKAlSCnNuYXBzaG90SWQ=');

@$core.Deprecated('Use snapshotRefDescriptor instead')
const SnapshotRef$json = {
  '1': 'SnapshotRef',
  '2': [
    {'1': 'snapshot_id', '3': 1, '4': 1, '5': 9, '10': 'snapshotId'},
  ],
};

/// Descriptor for `SnapshotRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List snapshotRefDescriptor = $convert.base64Decode(
    'CgtTbmFwc2hvdFJlZhIfCgtzbmFwc2hvdF9pZBgBIAEoCVIKc25hcHNob3RJZA==');

@$core.Deprecated('Use snapshotMessageDescriptor instead')
const SnapshotMessage$json = {
  '1': 'SnapshotMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'status', '3': 2, '4': 1, '5': 9, '10': 'status'},
    {'1': 'created_at', '3': 3, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'published_at', '3': 4, '4': 1, '5': 9, '10': 'publishedAt'},
    {'1': 'content_hash', '3': 5, '4': 1, '5': 9, '10': 'contentHash'},
    {'1': 'record_count', '3': 6, '4': 1, '5': 3, '10': 'recordCount'},
    {'1': 'error', '3': 7, '4': 1, '5': 9, '10': 'error'},
    {'1': 'as_of', '3': 8, '4': 1, '5': 9, '10': 'asOf'},
  ],
};

/// Descriptor for `SnapshotMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List snapshotMessageDescriptor = $convert.base64Decode(
    'Cg9TbmFwc2hvdE1lc3NhZ2USDgoCaWQYASABKAlSAmlkEhYKBnN0YXR1cxgCIAEoCVIGc3RhdH'
    'VzEh0KCmNyZWF0ZWRfYXQYAyABKAlSCWNyZWF0ZWRBdBIhCgxwdWJsaXNoZWRfYXQYBCABKAlS'
    'C3B1Ymxpc2hlZEF0EiEKDGNvbnRlbnRfaGFzaBgFIAEoCVILY29udGVudEhhc2gSIQoMcmVjb3'
    'JkX2NvdW50GAYgASgDUgtyZWNvcmRDb3VudBIUCgVlcnJvchgHIAEoCVIFZXJyb3ISEwoFYXNf'
    'b2YYCCABKAlSBGFzT2Y=');

@$core.Deprecated('Use agencyMessageDescriptor instead')
const AgencyMessage$json = {
  '1': 'AgencyMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'short_name', '3': 3, '4': 1, '5': 9, '10': 'shortName'},
    {'1': 'slug', '3': 4, '4': 1, '5': 9, '10': 'slug'},
    {'1': 'description', '3': 5, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `AgencyMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List agencyMessageDescriptor = $convert.base64Decode(
    'Cg1BZ2VuY3lNZXNzYWdlEg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEh0KCn'
    'Nob3J0X25hbWUYAyABKAlSCXNob3J0TmFtZRISCgRzbHVnGAQgASgJUgRzbHVnEiAKC2Rlc2Ny'
    'aXB0aW9uGAUgASgJUgtkZXNjcmlwdGlvbg==');

@$core.Deprecated('Use regulationMessageDescriptor instead')
const RegulationMessage$json = {
  '1': 'RegulationMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'chapter', '3': 3, '4': 1, '5': 9, '10': 'chapter'},
    {'1': 'subtitle', '3': 4, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'agency_id', '3': 5, '4': 1, '5': 9, '10': 'agencyId'},
  ],
};

/// Descriptor for `RegulationMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List regulationMessageDescriptor = $convert.base64Decode(
    'ChFSZWd1bGF0aW9uTWVzc2FnZRIOCgJpZBgBIAEoCVICaWQSFAoFdGl0bGUYAiABKAlSBXRpdG'
    'xlEhgKB2NoYXB0ZXIYAyABKAlSB2NoYXB0ZXISGgoIc3VidGl0bGUYBCABKAlSCHN1YnRpdGxl'
    'EhsKCWFnZW5jeV9pZBgFIAEoCVIIYWdlbmN5SWQ=');

@$core.Deprecated('Use idRequestDescriptor instead')
const IdRequest$json = {
  '1': 'IdRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'snapshot_id', '3': 2, '4': 1, '5': 9, '10': 'snapshotId'},
  ],
};

/// Descriptor for `IdRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List idRequestDescriptor = $convert.base64Decode(
    'CglJZFJlcXVlc3QSDgoCaWQYASABKAlSAmlkEh8KC3NuYXBzaG90X2lkGAIgASgJUgpzbmFwc2'
    'hvdElk');

@$core.Deprecated('Use agencyMetricsMessageDescriptor instead')
const AgencyMetricsMessage$json = {
  '1': 'AgencyMetricsMessage',
  '2': [
    {'1': 'agency_id', '3': 1, '4': 1, '5': 9, '10': 'agencyId'},
    {'1': 'snapshot_id', '3': 2, '4': 1, '5': 9, '10': 'snapshotId'},
    {'1': 'section_count', '3': 3, '4': 1, '5': 3, '10': 'sectionCount'},
    {'1': 'word_count', '3': 4, '4': 1, '5': 3, '10': 'wordCount'},
    {'1': 'change_count', '3': 5, '4': 1, '5': 3, '10': 'changeCount'},
    {'1': 'coverage', '3': 6, '4': 1, '5': 1, '10': 'coverage'},
  ],
};

/// Descriptor for `AgencyMetricsMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List agencyMetricsMessageDescriptor = $convert.base64Decode(
    'ChRBZ2VuY3lNZXRyaWNzTWVzc2FnZRIbCglhZ2VuY3lfaWQYASABKAlSCGFnZW5jeUlkEh8KC3'
    'NuYXBzaG90X2lkGAIgASgJUgpzbmFwc2hvdElkEiMKDXNlY3Rpb25fY291bnQYAyABKANSDHNl'
    'Y3Rpb25Db3VudBIdCgp3b3JkX2NvdW50GAQgASgDUgl3b3JkQ291bnQSIQoMY2hhbmdlX2NvdW'
    '50GAUgASgDUgtjaGFuZ2VDb3VudBIaCghjb3ZlcmFnZRgGIAEoAVIIY292ZXJhZ2U=');

@$core.Deprecated('Use agencyHistoryMessageDescriptor instead')
const AgencyHistoryMessage$json = {
  '1': 'AgencyHistoryMessage',
  '2': [
    {'1': 'agency_id', '3': 1, '4': 1, '5': 9, '10': 'agencyId'},
    {
      '1': 'points',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.ecfr.v1.HistoryPoint',
      '10': 'points'
    },
  ],
};

/// Descriptor for `AgencyHistoryMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List agencyHistoryMessageDescriptor = $convert.base64Decode(
    'ChRBZ2VuY3lIaXN0b3J5TWVzc2FnZRIbCglhZ2VuY3lfaWQYASABKAlSCGFnZW5jeUlkEi0KBn'
    'BvaW50cxgCIAMoCzIVLmVjZnIudjEuSGlzdG9yeVBvaW50UgZwb2ludHM=');

@$core.Deprecated('Use historyPointDescriptor instead')
const HistoryPoint$json = {
  '1': 'HistoryPoint',
  '2': [
    {'1': 'snapshot_id', '3': 1, '4': 1, '5': 9, '10': 'snapshotId'},
    {'1': 'date', '3': 2, '4': 1, '5': 9, '10': 'date'},
    {'1': 'section_count', '3': 3, '4': 1, '5': 3, '10': 'sectionCount'},
    {'1': 'word_count', '3': 4, '4': 1, '5': 3, '10': 'wordCount'},
  ],
};

/// Descriptor for `HistoryPoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List historyPointDescriptor = $convert.base64Decode(
    'CgxIaXN0b3J5UG9pbnQSHwoLc25hcHNob3RfaWQYASABKAlSCnNuYXBzaG90SWQSEgoEZGF0ZR'
    'gCIAEoCVIEZGF0ZRIjCg1zZWN0aW9uX2NvdW50GAMgASgDUgxzZWN0aW9uQ291bnQSHQoKd29y'
    'ZF9jb3VudBgEIAEoA1IJd29yZENvdW50');

@$core.Deprecated('Use integrityMessageDescriptor instead')
const IntegrityMessage$json = {
  '1': 'IntegrityMessage',
  '2': [
    {'1': 'snapshot_id', '3': 1, '4': 1, '5': 9, '10': 'snapshotId'},
    {'1': 'valid', '3': 2, '4': 1, '5': 8, '10': 'valid'},
    {'1': 'expected_hash', '3': 3, '4': 1, '5': 9, '10': 'expectedHash'},
    {'1': 'actual_hash', '3': 4, '4': 1, '5': 9, '10': 'actualHash'},
    {'1': 'details', '3': 5, '4': 1, '5': 9, '10': 'details'},
  ],
};

/// Descriptor for `IntegrityMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List integrityMessageDescriptor = $convert.base64Decode(
    'ChBJbnRlZ3JpdHlNZXNzYWdlEh8KC3NuYXBzaG90X2lkGAEgASgJUgpzbmFwc2hvdElkEhQKBX'
    'ZhbGlkGAIgASgIUgV2YWxpZBIjCg1leHBlY3RlZF9oYXNoGAMgASgJUgxleHBlY3RlZEhhc2gS'
    'HwoLYWN0dWFsX2hhc2gYBCABKAlSCmFjdHVhbEhhc2gSGAoHZGV0YWlscxgFIAEoCVIHZGV0YW'
    'lscw==');
