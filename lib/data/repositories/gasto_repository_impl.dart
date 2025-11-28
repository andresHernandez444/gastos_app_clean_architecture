import '../../domain/entities/gasto.dart';
import '../../domain/repositories/gasto_repository.dart';
import '../datasources/local_datasource.dart';
import '../models/gasto_model.dart';

class GastoRepositoryImpl implements GastoRepository {
  final LocalDataSource localDataSource;

  GastoRepositoryImpl(this.localDataSource);

  @override
  Future<void> addGasto(Gasto gasto) async {
    final gastoModel = GastoModel.fromEntity(gasto);
    await localDataSource.addGasto(gastoModel);
  }

  @override
  Future<List<Gasto>> getGastos() async {
    final modelos = await localDataSource.getGastos();
    return modelos; // Como GastoModel extiende de Gasto, esto funciona directo.
  }

  @override
  Future<void> deleteGasto(String id) async {
    await localDataSource.deleteGasto(id);
  }
}
