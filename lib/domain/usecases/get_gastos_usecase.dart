import '../entities/gasto.dart';
import '../repositories/gasto_repository.dart';

class GetGastosUseCase {
  final GastoRepository repository;

  GetGastosUseCase(this.repository);

  Future<List<Gasto>> call() {
    return repository.getGastos();
  }
}
