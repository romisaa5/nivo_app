import 'package:dio/dio.dart';
import 'package:nivo/core/networking/api_constants.dart';
import 'package:nivo/features/home/data/models/productivity_prediction_request.dart';
import 'package:nivo/features/home/data/models/productivity_prediction_response.dart';

/// Remote data source calling the FastAPI Student Productivity API endpoints.
class HomeRemoteDataSource {
  const HomeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<ProductivityHealthResponse> checkHealth() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.healthEndpoint,
    );
    return ProductivityHealthResponse.fromJson(response.data ?? const {});
  }

  Future<ProductivityPredictionResponse> predictProductivity(
    ProductivityPredictionRequest request,
  ) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.predictEndpoint,
      data: request.toJson(),
    );
    return ProductivityPredictionResponse.fromJson(response.data ?? const {});
  }
}
