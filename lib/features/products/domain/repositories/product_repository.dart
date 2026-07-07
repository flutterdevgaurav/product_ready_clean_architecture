import 'package:production_ready_app/features/products/domain/entities/product.dart';

abstract interface class ProductRepository {
  Future<List<Product>> getProducts();
}
