import 'package:get_it/get_it.dart';
import 'data/datasources/local_datasource.dart';
import 'data/repositories/gasto_repository_impl.dart';
import 'domain/repositories/gasto_repository.dart';
import 'domain/usecases/add_gasto_usecase.dart';
import 'domain/usecases/get_gastos_usecase.dart';
import 'presentation/providers/gasto_provider.dart';

final sl = GetIt.instance; // sl = Service Locator

Future<void> init() async {
  // 1. Providers (Gestor de Estado)
  // Todavía no hemos creado este archivo, saldrá rojo. ¡Es normal! Lo haremos en el sig. paso.
  sl.registerFactory(() => GastoProvider(
        getGastosUseCase: sl(),
        addGastoUseCase: sl(),
      ));

  // 2. Casos de Uso
  sl.registerLazySingleton(() => GetGastosUseCase(sl()));
  sl.registerLazySingleton(() => AddGastoUseCase(sl()));

  // 3. Repositorios
  sl.registerLazySingleton<GastoRepository>(
    () => GastoRepositoryImpl(sl()),
  );

  // 4. Data Sources
  sl.registerLazySingleton(() => LocalDataSource());
}
