// This is a generated file - do not edit.
//
// Generated from ecfr/v1/monthly_ingestion.proto.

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

import 'common.pb.dart' as $1;
import 'monthly_ingestion.pb.dart' as $0;

export 'monthly_ingestion.pb.dart';

@$pb.GrpcServiceName('ecfr.v1.MonthlyIngestionService')
class MonthlyIngestionServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  MonthlyIngestionServiceClient(super.channel,
      {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.MonthlyJobMessage> createJob(
    $0.CreateMonthlyJobRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createJob, request, options: options);
  }

  $grpc.ResponseFuture<$0.MonthlyJobList> listJobs(
    $1.PageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listJobs, request, options: options);
  }

  $grpc.ResponseFuture<$0.MonthlyJobMessage> getJob(
    $1.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getJob, request, options: options);
  }

  $grpc.ResponseFuture<$0.MonthlyJobMessage> pauseJob(
    $1.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$pauseJob, request, options: options);
  }

  $grpc.ResponseFuture<$0.MonthlyJobMessage> resumeJob(
    $1.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$resumeJob, request, options: options);
  }

  $grpc.ResponseFuture<$0.MonthlyJobMessage> cancelJob(
    $1.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$cancelJob, request, options: options);
  }

  // method descriptors

  static final _$createJob =
      $grpc.ClientMethod<$0.CreateMonthlyJobRequest, $0.MonthlyJobMessage>(
          '/ecfr.v1.MonthlyIngestionService/CreateJob',
          ($0.CreateMonthlyJobRequest value) => value.writeToBuffer(),
          $0.MonthlyJobMessage.fromBuffer);
  static final _$listJobs =
      $grpc.ClientMethod<$1.PageRequest, $0.MonthlyJobList>(
          '/ecfr.v1.MonthlyIngestionService/ListJobs',
          ($1.PageRequest value) => value.writeToBuffer(),
          $0.MonthlyJobList.fromBuffer);
  static final _$getJob =
      $grpc.ClientMethod<$1.IdRequest, $0.MonthlyJobMessage>(
          '/ecfr.v1.MonthlyIngestionService/GetJob',
          ($1.IdRequest value) => value.writeToBuffer(),
          $0.MonthlyJobMessage.fromBuffer);
  static final _$pauseJob =
      $grpc.ClientMethod<$1.IdRequest, $0.MonthlyJobMessage>(
          '/ecfr.v1.MonthlyIngestionService/PauseJob',
          ($1.IdRequest value) => value.writeToBuffer(),
          $0.MonthlyJobMessage.fromBuffer);
  static final _$resumeJob =
      $grpc.ClientMethod<$1.IdRequest, $0.MonthlyJobMessage>(
          '/ecfr.v1.MonthlyIngestionService/ResumeJob',
          ($1.IdRequest value) => value.writeToBuffer(),
          $0.MonthlyJobMessage.fromBuffer);
  static final _$cancelJob =
      $grpc.ClientMethod<$1.IdRequest, $0.MonthlyJobMessage>(
          '/ecfr.v1.MonthlyIngestionService/CancelJob',
          ($1.IdRequest value) => value.writeToBuffer(),
          $0.MonthlyJobMessage.fromBuffer);
}

@$pb.GrpcServiceName('ecfr.v1.MonthlyIngestionService')
abstract class MonthlyIngestionServiceBase extends $grpc.Service {
  $core.String get $name => 'ecfr.v1.MonthlyIngestionService';

  MonthlyIngestionServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.CreateMonthlyJobRequest, $0.MonthlyJobMessage>(
            'CreateJob',
            createJob_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CreateMonthlyJobRequest.fromBuffer(value),
            ($0.MonthlyJobMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.PageRequest, $0.MonthlyJobList>(
        'ListJobs',
        listJobs_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.PageRequest.fromBuffer(value),
        ($0.MonthlyJobList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.IdRequest, $0.MonthlyJobMessage>(
        'GetJob',
        getJob_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.IdRequest.fromBuffer(value),
        ($0.MonthlyJobMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.IdRequest, $0.MonthlyJobMessage>(
        'PauseJob',
        pauseJob_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.IdRequest.fromBuffer(value),
        ($0.MonthlyJobMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.IdRequest, $0.MonthlyJobMessage>(
        'ResumeJob',
        resumeJob_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.IdRequest.fromBuffer(value),
        ($0.MonthlyJobMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.IdRequest, $0.MonthlyJobMessage>(
        'CancelJob',
        cancelJob_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.IdRequest.fromBuffer(value),
        ($0.MonthlyJobMessage value) => value.writeToBuffer()));
  }

  $async.Future<$0.MonthlyJobMessage> createJob_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CreateMonthlyJobRequest> $request) async {
    return createJob($call, await $request);
  }

  $async.Future<$0.MonthlyJobMessage> createJob(
      $grpc.ServiceCall call, $0.CreateMonthlyJobRequest request);

  $async.Future<$0.MonthlyJobList> listJobs_Pre(
      $grpc.ServiceCall $call, $async.Future<$1.PageRequest> $request) async {
    return listJobs($call, await $request);
  }

  $async.Future<$0.MonthlyJobList> listJobs(
      $grpc.ServiceCall call, $1.PageRequest request);

  $async.Future<$0.MonthlyJobMessage> getJob_Pre(
      $grpc.ServiceCall $call, $async.Future<$1.IdRequest> $request) async {
    return getJob($call, await $request);
  }

  $async.Future<$0.MonthlyJobMessage> getJob(
      $grpc.ServiceCall call, $1.IdRequest request);

  $async.Future<$0.MonthlyJobMessage> pauseJob_Pre(
      $grpc.ServiceCall $call, $async.Future<$1.IdRequest> $request) async {
    return pauseJob($call, await $request);
  }

  $async.Future<$0.MonthlyJobMessage> pauseJob(
      $grpc.ServiceCall call, $1.IdRequest request);

  $async.Future<$0.MonthlyJobMessage> resumeJob_Pre(
      $grpc.ServiceCall $call, $async.Future<$1.IdRequest> $request) async {
    return resumeJob($call, await $request);
  }

  $async.Future<$0.MonthlyJobMessage> resumeJob(
      $grpc.ServiceCall call, $1.IdRequest request);

  $async.Future<$0.MonthlyJobMessage> cancelJob_Pre(
      $grpc.ServiceCall $call, $async.Future<$1.IdRequest> $request) async {
    return cancelJob($call, await $request);
  }

  $async.Future<$0.MonthlyJobMessage> cancelJob(
      $grpc.ServiceCall call, $1.IdRequest request);
}
