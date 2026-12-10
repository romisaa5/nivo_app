/// FastAPI endpoints and API configuration derived from the live
/// OpenAPI specification at https://focus-productivity-api.vercel.app/openapi.json.
class ApiConstants {
  const ApiConstants._();

  static const String baseUrl = 'https://focus-productivity-api.vercel.app';

  static const String apiKey = String.fromEnvironment(
    'FOCUS_API_KEY',
    defaultValue: 'FocusAPI_2026_X9mK7pQ2vL8nR5tW3zA2',
  );

  static const String apiKeyHeader = 'X-API-Key';

  static const String rootEndpoint = '/';
  static const String healthEndpoint = '/health';
  static const String predictEndpoint = '/predict';
}
