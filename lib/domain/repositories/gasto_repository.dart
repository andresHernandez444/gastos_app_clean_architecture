import '../entities/gasto.dart';

abstract class GastoRepository {
  Future<void> addGasto(Gasto gasto);
  Future<List<Gasto>> getGastos();
  Future<void> deleteGasto(String id);
}
