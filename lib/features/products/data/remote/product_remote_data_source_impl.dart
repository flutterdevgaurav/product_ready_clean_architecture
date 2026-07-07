import 'package:dio/dio.dart';
import 'package:production_ready_app/core/networks/api_client.dart';
import 'package:production_ready_app/features/products/data/models/product_model.dart';
import 'package:production_ready_app/features/products/data/remote/product_remote_data_source.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl({required ApiClient apiClient})
    : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _apiClient.get('/products');
      final List<dynamic> jsonList = response.data;
      return jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Failed to fetch products: $e');
    }
  }
}
