import 'package:production_ready_app/features/products/data/models/product_model.dart';
import 'package:production_ready_app/features/products/domain/entities/product.dart';

extension ProductMapper on ProductModel {
  Product toEntity() {
    return Product(
      id: id,
      title: title,
      price: price,
      description: description,
      category: category,
      image: image,
    );
  }
}
