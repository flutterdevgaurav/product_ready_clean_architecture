import 'package:dio/dio.dart';
import 'package:production_ready_app/features/products/data/models/product_model.dart';
import 'package:production_ready_app/features/products/data/remote/product_remote_data_source.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dio.get('/products');
      final List<dynamic> jsonList = response.data;
      return jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Failed to fetch products!: $e');
    }
  }
}
