import 'package:production_ready_app/core/error/exception.dart';
import 'package:production_ready_app/features/products/data/mappers/product_mapper.dart';
import 'package:production_ready_app/features/products/data/remote/product_remote_data_source.dart';
import 'package:production_ready_app/features/products/domain/entities/product.dart';
import 'package:production_ready_app/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({required ProductRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  final ProductRemoteDataSource _remoteDataSource;

  @override
  Future<List<Product>> getProducts() async {
    try {
      final models = await _remoteDataSource.getProducts();
      return models.map((model) => model.toEntity()).toList();
    } on AppException {
      rethrow;
    }
  }
}
