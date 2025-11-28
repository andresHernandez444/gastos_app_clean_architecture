import 'package:flutter_test/flutter_test.dart';
import 'package:gastos_app/domain/entities/gasto.dart';
import 'package:gastos_app/domain/repositories/gasto_repository.dart';
import 'package:gastos_app/domain/usecases/add_gasto_usecase.dart';

// 1. Creamos un "Repositorio Falso" para no usar la base de datos real en los tests
class FakeGastoRepository implements GastoRepository {
  var gastos = <Gasto>[];

  @override
  Future<void> addGasto(Gasto gasto) async {
    gastos.add(gasto);
  }

  @override
  Future<List<Gasto>> getGastos() async {
    return gastos;
  }

  @override
  Future<void> deleteGasto(String id) async {
    gastos.removeWhere((g) => g.id == id);
  }
}

void main() {
  group('AddGastoUseCase Test', () {
    late AddGastoUseCase useCase;
    late FakeGastoRepository fakeRepository;

    setUp(() {
      fakeRepository = FakeGastoRepository();
      useCase = AddGastoUseCase(fakeRepository);
    });

    // PRUEBA 1: Verificar que guarda correctamente si los datos están bien
    test('Debe llamar al repositorio si el monto es positivo', () async {
      // Arrange (Preparar)
      final gasto = Gasto(
        id: '1',
        titulo: 'Coca Cola',
        monto: 5000,
        fecha: DateTime.now(),
      );

      // Act (Ejecutar)
      await useCase(gasto);

      // Assert (Verificar)
      expect(fakeRepository.gastos.length, 1);
      expect(fakeRepository.gastos.first.titulo, 'Coca Cola');
    });

    // PRUEBA 2: Verificar lógica de negocio (Validación)
    test('Debe lanzar error si el monto es 0 o negativo', () async {
      // Arrange
      final gastoInvalido = Gasto(
        id: '2',
        titulo: 'Error',
        monto: -100, // Monto inválido
        fecha: DateTime.now(),
      );

      // Act & Assert
      // Esperamos que lance una excepción
      expect(
        () async => await useCase(gastoInvalido),
        throwsException,
      );
    });
  });
}
