import 'package:get_it/get_it.dart';
import 'package:production_ready_app/core/networks/api_client.dart';
import 'package:production_ready_app/features/products/data/remote/product_remote_data_source.dart';
import 'package:production_ready_app/features/products/data/remote/product_remote_data_source_impl.dart';
import 'package:production_ready_app/features/products/domain/repositories/product_repository.dart';
import 'package:production_ready_app/features/products/domain/repositories/product_repository_impl.dart';
import 'package:production_ready_app/features/products/domain/usecases/get_product_usecase.dart';

void registerProductModule(GetIt getIt) {
  getIt.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(apiClient: getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: getIt<ProductRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(repository: getIt<ProductRepository>()),
  );
}
