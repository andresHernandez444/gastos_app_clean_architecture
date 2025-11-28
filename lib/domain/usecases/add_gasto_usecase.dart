import '../entities/gasto.dart';
import '../repositories/gasto_repository.dart';

class AddGastoUseCase {
  final GastoRepository repository;

  AddGastoUseCase(this.repository);

  Future<void> call(Gasto gasto) {
    if (gasto.monto <= 0) {
      throw Exception("El monto debe ser mayor a 0"); // Lógica de validación
    }
    return repository.addGasto(gasto);
  }
}
