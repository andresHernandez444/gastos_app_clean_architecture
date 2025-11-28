import 'package:hive/hive.dart';
import '../../domain/entities/gasto.dart';

part 'gasto_model.g.dart'; // Esta línea saldrá en rojo hasta que ejecutemos el comando mágico.

@HiveType(typeId: 0)
class GastoModel extends Gasto {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String titulo;
  @HiveField(2)
  final double monto;
  @HiveField(3)
  final DateTime fecha;

  const GastoModel({
    required this.id,
    required this.titulo,
    required this.monto,
    required this.fecha,
  }) : super(id: id, titulo: titulo, monto: monto, fecha: fecha);

  // Convertir de Entidad a Modelo
  factory GastoModel.fromEntity(Gasto gasto) {
    return GastoModel(
      id: gasto.id,
      titulo: gasto.titulo,
      monto: gasto.monto,
      fecha: gasto.fecha,
    );
  }
}
