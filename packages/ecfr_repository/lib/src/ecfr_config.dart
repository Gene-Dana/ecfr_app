class EcfrConfig {
  const EcfrConfig({
    required this.host,
    this.port = 50051,
    this.webPort = 8081,
    this.secure = false,
    this.webSecure = false,
    this.requestTimeout = const Duration(seconds: 30),
    this.connectionTimeout = const Duration(seconds: 10),
  });

  final String host;
  final int port;
  final int webPort;
  final bool secure;
  final bool webSecure;
  final Duration requestTimeout;
  final Duration connectionTimeout;
}
