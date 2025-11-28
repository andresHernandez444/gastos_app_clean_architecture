import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/gasto.dart';
import '../../domain/usecases/add_gasto_usecase.dart';
import '../../domain/usecases/get_gastos_usecase.dart';

class GastoProvider extends ChangeNotifier {
  final GetGastosUseCase getGastosUseCase;
  final AddGastoUseCase addGastoUseCase;

  List<Gasto> _gastos = [];
  double _total = 0;

  List<Gasto> get gastos => _gastos;
  double get total => _total;

  GastoProvider({
    required this.getGastosUseCase,
    required this.addGastoUseCase,
  });

  // Carga los datos al iniciar
  Future<void> loadGastos() async {
    _gastos = await getGastosUseCase();
    _calculateTotal();
    notifyListeners(); // ¡Avisa a la UI que se actualice!
  }

  Future<void> addGasto(String titulo, double monto) async {
    final newGasto = Gasto(
      id: const Uuid().v4(), // Genera ID único
      titulo: titulo,
      monto: monto,
      fecha: DateTime.now(),
    );
    await addGastoUseCase(newGasto);
    await loadGastos(); // Recarga la lista
  }

  // Lógica de negocio simple: Cálculo de totales
  void _calculateTotal() {
    _total = _gastos.fold(0, (sum, item) => sum + item.monto);
  }
}
