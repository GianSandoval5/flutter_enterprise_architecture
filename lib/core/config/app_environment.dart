enum AppEnvironment {
  dev(
    name: 'dev',
    baseUrl: String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://jsonplaceholder.typicode.com',
    ),
    enableNetworkLogs: true,
  ),
  staging(
    name: 'staging',
    baseUrl: String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://staging-api.example.com',
    ),
    enableNetworkLogs: true,
  ),
  prod(
    name: 'prod',
    baseUrl: String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://api.example.com',
    ),
    enableNetworkLogs: false,
  );

  const AppEnvironment({
    required this.name,
    required this.baseUrl,
    required this.enableNetworkLogs,
  });

  final String name;
  final String baseUrl;
  final bool enableNetworkLogs;

  static AppEnvironment fromName(String value) {
    return AppEnvironment.values.firstWhere(
      (environment) => environment.name == value,
      orElse: () => AppEnvironment.dev,
    );
  }
}
