// This is a generated file - do not edit.
//
// Generated from ecfr/v1/ingestion.proto.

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

@$core.Deprecated('Use startIngestionRequestDescriptor instead')
const StartIngestionRequest$json = {
  '1': 'StartIngestionRequest',
  '2': [
    {'1': 'as_of', '3': 1, '4': 1, '5': 9, '10': 'asOf'},
  ],
};

/// Descriptor for `StartIngestionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startIngestionRequestDescriptor =
    $convert.base64Decode(
        'ChVTdGFydEluZ2VzdGlvblJlcXVlc3QSEwoFYXNfb2YYASABKAlSBGFzT2Y=');

@$core.Deprecated('Use jobListDescriptor instead')
const JobList$json = {
  '1': 'JobList',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.ecfr.v1.JobMessage',
      '10': 'items'
    },
  ],
};

/// Descriptor for `JobList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List jobListDescriptor = $convert.base64Decode(
    'CgdKb2JMaXN0EikKBWl0ZW1zGAEgAygLMhMuZWNmci52MS5Kb2JNZXNzYWdlUgVpdGVtcw==');

@$core.Deprecated('Use jobMessageDescriptor instead')
const JobMessage$json = {
  '1': 'JobMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'status', '3': 2, '4': 1, '5': 9, '10': 'status'},
    {'1': 'created_at', '3': 3, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'snapshot_id', '3': 4, '4': 1, '5': 9, '10': 'snapshotId'},
    {'1': 'message', '3': 5, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `JobMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List jobMessageDescriptor = $convert.base64Decode(
    'CgpKb2JNZXNzYWdlEg4KAmlkGAEgASgJUgJpZBIWCgZzdGF0dXMYAiABKAlSBnN0YXR1cxIdCg'
    'pjcmVhdGVkX2F0GAMgASgJUgljcmVhdGVkQXQSHwoLc25hcHNob3RfaWQYBCABKAlSCnNuYXBz'
    'aG90SWQSGAoHbWVzc2FnZRgFIAEoCVIHbWVzc2FnZQ==');
