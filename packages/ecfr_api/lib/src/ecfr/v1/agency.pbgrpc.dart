// This is a generated file - do not edit.
//
// Generated from ecfr/v1/agency.proto.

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

import 'agency.pb.dart' as $1;
import 'common.pb.dart' as $0;

export 'agency.pb.dart';

@$pb.GrpcServiceName('ecfr.v1.AgencyService')
class AgencyServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  AgencyServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$1.AgencyList> listAgencies(
    $0.PageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listAgencies, request, options: options);
  }

  $grpc.ResponseFuture<$0.AgencyMessage> getAgency(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAgency, request, options: options);
  }

  $grpc.ResponseFuture<$0.AgencyMetricsMessage> getAgencyMetrics(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAgencyMetrics, request, options: options);
  }

  $grpc.ResponseFuture<$0.AgencyHistoryMessage> getAgencyHistory(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAgencyHistory, request, options: options);
  }

  // method descriptors

  static final _$listAgencies =
      $grpc.ClientMethod<$0.PageRequest, $1.AgencyList>(
          '/ecfr.v1.AgencyService/ListAgencies',
          ($0.PageRequest value) => value.writeToBuffer(),
          $1.AgencyList.fromBuffer);
  static final _$getAgency = $grpc.ClientMethod<$0.IdRequest, $0.AgencyMessage>(
      '/ecfr.v1.AgencyService/GetAgency',
      ($0.IdRequest value) => value.writeToBuffer(),
      $0.AgencyMessage.fromBuffer);
  static final _$getAgencyMetrics =
      $grpc.ClientMethod<$0.IdRequest, $0.AgencyMetricsMessage>(
          '/ecfr.v1.AgencyService/GetAgencyMetrics',
          ($0.IdRequest value) => value.writeToBuffer(),
          $0.AgencyMetricsMessage.fromBuffer);
  static final _$getAgencyHistory =
      $grpc.ClientMethod<$0.IdRequest, $0.AgencyHistoryMessage>(
          '/ecfr.v1.AgencyService/GetAgencyHistory',
          ($0.IdRequest value) => value.writeToBuffer(),
          $0.AgencyHistoryMessage.fromBuffer);
}

@$pb.GrpcServiceName('ecfr.v1.AgencyService')
abstract class AgencyServiceBase extends $grpc.Service {
  $core.String get $name => 'ecfr.v1.AgencyService';

  AgencyServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.PageRequest, $1.AgencyList>(
        'ListAgencies',
        listAgencies_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.PageRequest.fromBuffer(value),
        ($1.AgencyList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $0.AgencyMessage>(
        'GetAgency',
        getAgency_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($0.AgencyMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $0.AgencyMetricsMessage>(
        'GetAgencyMetrics',
        getAgencyMetrics_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($0.AgencyMetricsMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $0.AgencyHistoryMessage>(
        'GetAgencyHistory',
        getAgencyHistory_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($0.AgencyHistoryMessage value) => value.writeToBuffer()));
  }

  $async.Future<$1.AgencyList> listAgencies_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.PageRequest> $request) async {
    return listAgencies($call, await $request);
  }

  $async.Future<$1.AgencyList> listAgencies(
      $grpc.ServiceCall call, $0.PageRequest request);

  $async.Future<$0.AgencyMessage> getAgency_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getAgency($call, await $request);
  }

  $async.Future<$0.AgencyMessage> getAgency(
      $grpc.ServiceCall call, $0.IdRequest request);

  $async.Future<$0.AgencyMetricsMessage> getAgencyMetrics_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getAgencyMetrics($call, await $request);
  }

  $async.Future<$0.AgencyMetricsMessage> getAgencyMetrics(
      $grpc.ServiceCall call, $0.IdRequest request);

  $async.Future<$0.AgencyHistoryMessage> getAgencyHistory_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getAgencyHistory($call, await $request);
  }

  $async.Future<$0.AgencyHistoryMessage> getAgencyHistory(
      $grpc.ServiceCall call, $0.IdRequest request);
}
