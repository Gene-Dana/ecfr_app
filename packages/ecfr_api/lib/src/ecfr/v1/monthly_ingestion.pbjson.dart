// This is a generated file - do not edit.
//
// Generated from ecfr/v1/monthly_ingestion.proto.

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

@$core.Deprecated('Use createMonthlyJobRequestDescriptor instead')
const CreateMonthlyJobRequest$json = {
  '1': 'CreateMonthlyJobRequest',
  '2': [
    {'1': 'start_month', '3': 1, '4': 1, '5': 9, '10': 'startMonth'},
    {'1': 'end_month', '3': 2, '4': 1, '5': 9, '10': 'endMonth'},
  ],
};

/// Descriptor for `CreateMonthlyJobRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createMonthlyJobRequestDescriptor =
    $convert.base64Decode(
        'ChdDcmVhdGVNb250aGx5Sm9iUmVxdWVzdBIfCgtzdGFydF9tb250aBgBIAEoCVIKc3RhcnRNb2'
        '50aBIbCgllbmRfbW9udGgYAiABKAlSCGVuZE1vbnRo');

@$core.Deprecated('Use monthlyJobListDescriptor instead')
const MonthlyJobList$json = {
  '1': 'MonthlyJobList',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.ecfr.v1.MonthlyJobMessage',
      '10': 'items'
    },
  ],
};

/// Descriptor for `MonthlyJobList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List monthlyJobListDescriptor = $convert.base64Decode(
    'Cg5Nb250aGx5Sm9iTGlzdBIwCgVpdGVtcxgBIAMoCzIaLmVjZnIudjEuTW9udGhseUpvYk1lc3'
    'NhZ2VSBWl0ZW1z');

@$core.Deprecated('Use monthlyJobMessageDescriptor instead')
const MonthlyJobMessage$json = {
  '1': 'MonthlyJobMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'status', '3': 2, '4': 1, '5': 9, '10': 'status'},
    {'1': 'month_start', '3': 3, '4': 1, '5': 9, '10': 'monthStart'},
    {'1': 'month_end', '3': 4, '4': 1, '5': 9, '10': 'monthEnd'},
    {'1': 'current_as_of', '3': 5, '4': 1, '5': 9, '10': 'currentAsOf'},
    {'1': 'completed_months', '3': 6, '4': 1, '5': 5, '10': 'completedMonths'},
    {'1': 'message', '3': 7, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `MonthlyJobMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List monthlyJobMessageDescriptor = $convert.base64Decode(
    'ChFNb250aGx5Sm9iTWVzc2FnZRIOCgJpZBgBIAEoCVICaWQSFgoGc3RhdHVzGAIgASgJUgZzdG'
    'F0dXMSHwoLbW9udGhfc3RhcnQYAyABKAlSCm1vbnRoU3RhcnQSGwoJbW9udGhfZW5kGAQgASgJ'
    'Ughtb250aEVuZBIiCg1jdXJyZW50X2FzX29mGAUgASgJUgtjdXJyZW50QXNPZhIpChBjb21wbG'
    'V0ZWRfbW9udGhzGAYgASgFUg9jb21wbGV0ZWRNb250aHMSGAoHbWVzc2FnZRgHIAEoCVIHbWVz'
    'c2FnZQ==');
