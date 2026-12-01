// This is a generated file - do not edit.
//
// Generated from ecfr/v1/regulation.proto.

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
import 'regulation.pb.dart' as $1;

export 'regulation.pb.dart';

@$pb.GrpcServiceName('ecfr.v1.RegulationService')
class RegulationServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  RegulationServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$1.RegulationList> listRegulations(
    $0.PageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listRegulations, request, options: options);
  }

  $grpc.ResponseFuture<$0.RegulationMessage> getRegulation(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getRegulation, request, options: options);
  }

  $grpc.ResponseFuture<$1.SectionVersionList> listSectionVersions(
    $0.IdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listSectionVersions, request, options: options);
  }

  // method descriptors

  static final _$listRegulations =
      $grpc.ClientMethod<$0.PageRequest, $1.RegulationList>(
          '/ecfr.v1.RegulationService/ListRegulations',
          ($0.PageRequest value) => value.writeToBuffer(),
          $1.RegulationList.fromBuffer);
  static final _$getRegulation =
      $grpc.ClientMethod<$0.IdRequest, $0.RegulationMessage>(
          '/ecfr.v1.RegulationService/GetRegulation',
          ($0.IdRequest value) => value.writeToBuffer(),
          $0.RegulationMessage.fromBuffer);
  static final _$listSectionVersions =
      $grpc.ClientMethod<$0.IdRequest, $1.SectionVersionList>(
          '/ecfr.v1.RegulationService/ListSectionVersions',
          ($0.IdRequest value) => value.writeToBuffer(),
          $1.SectionVersionList.fromBuffer);
}

@$pb.GrpcServiceName('ecfr.v1.RegulationService')
abstract class RegulationServiceBase extends $grpc.Service {
  $core.String get $name => 'ecfr.v1.RegulationService';

  RegulationServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.PageRequest, $1.RegulationList>(
        'ListRegulations',
        listRegulations_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.PageRequest.fromBuffer(value),
        ($1.RegulationList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $0.RegulationMessage>(
        'GetRegulation',
        getRegulation_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($0.RegulationMessage value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdRequest, $1.SectionVersionList>(
        'ListSectionVersions',
        listSectionVersions_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IdRequest.fromBuffer(value),
        ($1.SectionVersionList value) => value.writeToBuffer()));
  }

  $async.Future<$1.RegulationList> listRegulations_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.PageRequest> $request) async {
    return listRegulations($call, await $request);
  }

  $async.Future<$1.RegulationList> listRegulations(
      $grpc.ServiceCall call, $0.PageRequest request);

  $async.Future<$0.RegulationMessage> getRegulation_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return getRegulation($call, await $request);
  }

  $async.Future<$0.RegulationMessage> getRegulation(
      $grpc.ServiceCall call, $0.IdRequest request);

  $async.Future<$1.SectionVersionList> listSectionVersions_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.IdRequest> $request) async {
    return listSectionVersions($call, await $request);
  }

  $async.Future<$1.SectionVersionList> listSectionVersions(
      $grpc.ServiceCall call, $0.IdRequest request);
}
