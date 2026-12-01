// This is a generated file - do not edit.
//
// Generated from ecfr/v1/integrity.proto.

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

export 'integrity.pb.dart';

@$pb.GrpcServiceName('ecfr.v1.IntegrityService')
class IntegrityServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  IntegrityServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.IntegrityMessage> getAgencyIntegrity(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAgencyIntegrity, request, options: options);
  }

  // method descriptors

  static final _$getAgencyIntegrity =
      $grpc.ClientMethod<$0.IdRequest, $0.IntegrityMessage>(
          '/ecfr.v1.IntegrityService/GetAgencyIntegrity',
          ($0.IdRequest value) => value.writeToBuffer(),
          $0.IntegrityMessage.fromBuffer);
}

@$pb.GrpcServiceName('ecfr.v1.IntegrityService')
abstract class IntegrityServiceBase extends $grpc.Service {
  $core.String get $name => 'ecfr.v1.IntegrityService';

  IntegrityServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $0.IntegrityMessage>(
        'GetAgencyIntegrity',
        getAgencyIntegrity_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($0.IntegrityMessage value) => value.writeToBuffer()));
  }

  $async.Future<$0.IntegrityMessage> getAgencyIntegrity_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getAgencyIntegrity($call, await $request);
  }

  $async.Future<$0.IntegrityMessage> getAgencyIntegrity(
      $grpc.ServiceCall call, $0.IdRequest request);
}
