/// Exact FastAPI `PredictionResponse` and `HealthResponse` DTOs from openapi.json.
class ProductivityPredictionResponse {
  const ProductivityPredictionResponse({required this.productivityScore});

  final int productivityScore;

  factory ProductivityPredictionResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['productivity_score'];
    final parsed = raw is num ? raw.round() : int.tryParse('$raw') ?? 0;
    return ProductivityPredictionResponse(
      productivityScore: parsed.clamp(0, 100),
    );
  }
}

class ProductivityHealthResponse {
  const ProductivityHealthResponse({
    required this.status,
    required this.modelLoaded,
    required this.expectedFeatures,
    this.message,
  });

  final String status;
  final bool modelLoaded;
  final List<String> expectedFeatures;
  final String? message;

  factory ProductivityHealthResponse.fromJson(Map<String, dynamic> json) {
    final featuresRaw = json['expected_features'];
    return ProductivityHealthResponse(
      status: json['status']?.toString() ?? 'unknown',
      modelLoaded: json['model_loaded'] == true,
      expectedFeatures: featuresRaw is List
          ? featuresRaw.map((e) => e.toString()).toList()
          : const [],
      message: json['message']?.toString(),
    );
  }
}
