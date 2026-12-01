// This is a generated file - do not edit.
//
// Generated from ecfr/v1/snapshot.proto.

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
import 'snapshot.pb.dart' as $1;

export 'snapshot.pb.dart';

@$pb.GrpcServiceName('ecfr.v1.SnapshotService')
class SnapshotServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  SnapshotServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$1.SnapshotList> listSnapshots(
    $0.PageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listSnapshots, request, options: options);
  }

  $grpc.ResponseFuture<$0.SnapshotMessage> getSnapshot(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSnapshot, request, options: options);
  }

  $grpc.ResponseFuture<$0.SnapshotMessage> getCurrentSnapshot(
    $0.Empty request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getCurrentSnapshot, request, options: options);
  }

  // method descriptors

  static final _$listSnapshots =
      $grpc.ClientMethod<$0.PageRequest, $1.SnapshotList>(
          '/ecfr.v1.SnapshotService/ListSnapshots',
          ($0.PageRequest value) => value.writeToBuffer(),
          $1.SnapshotList.fromBuffer);
  static final _$getSnapshot =
      $grpc.ClientMethod<$0.IdRequest, $0.SnapshotMessage>(
          '/ecfr.v1.SnapshotService/GetSnapshot',
          ($0.IdRequest value) => value.writeToBuffer(),
          $0.SnapshotMessage.fromBuffer);
  static final _$getCurrentSnapshot =
      $grpc.ClientMethod<$0.Empty, $0.SnapshotMessage>(
          '/ecfr.v1.SnapshotService/GetCurrentSnapshot',
          ($0.Empty value) => value.writeToBuffer(),
          $0.SnapshotMessage.fromBuffer);
}

@$pb.GrpcServiceName('ecfr.v1.SnapshotService')
abstract class SnapshotServiceBase extends $grpc.Service {
  $core.String get $name => 'ecfr.v1.SnapshotService';

  SnapshotServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.PageRequest, $1.SnapshotList>(
        'ListSnapshots',
        listSnapshots_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.PageRequest.fromBuffer(value),
        ($1.SnapshotList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $0.SnapshotMessage>(
        'GetSnapshot',
        getSnapshot_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($0.SnapshotMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.Empty, $0.SnapshotMessage>(
        'GetCurrentSnapshot',
        getCurrentSnapshot_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.Empty.fromBuffer(value),
        ($0.SnapshotMessage value) => value.writeToBuffer()));
  }

  $async.Future<$1.SnapshotList> listSnapshots_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.PageRequest> $request) async {
    return listSnapshots($call, await $request);
  }

  $async.Future<$1.SnapshotList> listSnapshots(
      $grpc.ServiceCall call, $0.PageRequest request);

  $async.Future<$0.SnapshotMessage> getSnapshot_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getSnapshot($call, await $request);
  }

  $async.Future<$0.SnapshotMessage> getSnapshot(
      $grpc.ServiceCall call, $0.IdRequest request);

  $async.Future<$0.SnapshotMessage> getCurrentSnapshot_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.Empty> $request) async {
    return getCurrentSnapshot($call, await $request);
  }

  $async.Future<$0.SnapshotMessage> getCurrentSnapshot(
      $grpc.ServiceCall call, $0.Empty request);
}
