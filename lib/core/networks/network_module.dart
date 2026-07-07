import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:production_ready_app/core/networks/api_client.dart';
import 'package:production_ready_app/core/networks/api_client_impl.dart';

void registerNetworkModule(GetIt getIt) {
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio();
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
      sendTimeout: Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );
    return dio;
  });

  getIt.registerLazySingleton<ApiClient>(() {
    return ApiClientImpl(dio: getIt<Dio>());
  });
}
