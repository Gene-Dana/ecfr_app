// This is a generated file - do not edit.
//
// Generated from ecfr/v1/history.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pb.dart' as $0;

export 'history.pb.dart';

@$pb.GrpcServiceName('ecfr.v1.HistoryService')
class HistoryServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  HistoryServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.AgencyHistoryMessage> getAgencyHistory(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAgencyHistory, request, options: options);
  }

  // method descriptors

  static final _$getAgencyHistory =
      $grpc.ClientMethod<$0.IdRequest, $0.AgencyHistoryMessage>(
          '/ecfr.v1.HistoryService/GetAgencyHistory',
          ($0.IdRequest value) => value.writeToBuffer(),
          $0.AgencyHistoryMessage.fromBuffer);
}

@$pb.GrpcServiceName('ecfr.v1.HistoryService')
abstract class HistoryServiceBase extends $grpc.Service {
  $core.String get $name => 'ecfr.v1.HistoryService';

  HistoryServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $0.AgencyHistoryMessage>(
        'GetAgencyHistory',
        getAgencyHistory_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($0.AgencyHistoryMessage value) => value.writeToBuffer()));
  }

  $async.Future<$0.AgencyHistoryMessage> getAgencyHistory_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getAgencyHistory($call, await $request);
  }

  $async.Future<$0.AgencyHistoryMessage> getAgencyHistory(
      $grpc.ServiceCall call, $0.IdRequest request);
}
