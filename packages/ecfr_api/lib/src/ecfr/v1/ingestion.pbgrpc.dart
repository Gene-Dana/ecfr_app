// This is a generated file - do not edit.
//
// Generated from ecfr/v1/ingestion.proto.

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
import 'ingestion.pb.dart' as $1;

export 'ingestion.pb.dart';

@$pb.GrpcServiceName('ecfr.v1.IngestionService')
class IngestionServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  IngestionServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$1.JobList> listJobs(
    $0.PageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listJobs, request, options: options);
  }

  $grpc.ResponseFuture<$1.JobMessage> getJob(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getJob, request, options: options);
  }

  $grpc.ResponseFuture<$1.JobMessage> startIngestion(
    $1.StartIngestionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$startIngestion, request, options: options);
  }

  // method descriptors

  static final _$listJobs = $grpc.ClientMethod<$0.PageRequest, $1.JobList>(
      '/ecfr.v1.IngestionService/ListJobs',
      ($0.PageRequest value) => value.writeToBuffer(),
      $1.JobList.fromBuffer);
  static final _$getJob = $grpc.ClientMethod<$0.IdRequest, $1.JobMessage>(
      '/ecfr.v1.IngestionService/GetJob',
      ($0.IdRequest value) => value.writeToBuffer(),
      $1.JobMessage.fromBuffer);
  static final _$startIngestion =
      $grpc.ClientMethod<$1.StartIngestionRequest, $1.JobMessage>(
          '/ecfr.v1.IngestionService/StartIngestion',
          ($1.StartIngestionRequest value) => value.writeToBuffer(),
          $1.JobMessage.fromBuffer);
}

@$pb.GrpcServiceName('ecfr.v1.IngestionService')
abstract class IngestionServiceBase extends $grpc.Service {
  $core.String get $name => 'ecfr.v1.IngestionService';

  IngestionServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.PageRequest, $1.JobList>(
        'ListJobs',
        listJobs_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.PageRequest.fromBuffer(value),
        ($1.JobList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $1.JobMessage>(
        'GetJob',
        getJob_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($1.JobMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.StartIngestionRequest, $1.JobMessage>(
        'StartIngestion',
        startIngestion_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $1.StartIngestionRequest.fromBuffer(value),
        ($1.JobMessage value) => value.writeToBuffer()));
  }

  $async.Future<$1.JobList> listJobs_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.PageRequest> $request) async {
    return listJobs($call, await $request);
  }

  $async.Future<$1.JobList> listJobs(
      $grpc.ServiceCall call, $0.PageRequest request);

  $async.Future<$1.JobMessage> getJob_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getJob($call, await $request);
  }

  $async.Future<$1.JobMessage> getJob(
      $grpc.ServiceCall call, $0.IdRequest request);

  $async.Future<$1.JobMessage> startIngestion_Pre($grpc.ServiceCall $call,
      $async.Future<$1.StartIngestionRequest> $request) async {
    return startIngestion($call, await $request);
  }

  $async.Future<$1.JobMessage> startIngestion(
      $grpc.ServiceCall call, $1.StartIngestionRequest request);
}
