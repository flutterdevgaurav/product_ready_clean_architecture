import 'package:get_it/get_it.dart';
import 'package:production_ready_app/core/networks/network_module.dart';
import 'package:production_ready_app/features/products/di/product_module.dart';

final getIt = GetIt.instance;

Future<void> setDependencies() async {
  registerNetworkModule(getIt);
  registerProductModule(getIt);
}
