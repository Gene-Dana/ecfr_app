enum EcfrErrorType {
  unavailable,
  notFound,
  unauthenticated,
  permissionDenied,
  deadlineExceeded,
  invalidArgument,
  failedPrecondition,
  internal,
  unknown,
}

class EcfrException implements Exception {
  const EcfrException({
    required this.type,
    required this.message,
  });

  final EcfrErrorType type;
  final String message;

  @override
  String toString() => 'EcfrException($type): $message';
}
