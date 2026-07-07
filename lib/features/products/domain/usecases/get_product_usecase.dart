import 'package:production_ready_app/features/products/domain/entities/product.dart';
import 'package:production_ready_app/features/products/domain/repositories/product_repository.dart';

class GetProductsUseCase {
  GetProductsUseCase({required ProductRepository repository})
    : _repository = repository;

  final ProductRepository _repository;

  Future<List<Product>> call() {
    return _repository.getProducts();
  }
}
