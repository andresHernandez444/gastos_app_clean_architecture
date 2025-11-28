import 'package:equatable/equatable.dart';

class Gasto extends Equatable {
  final String id;
  final String titulo;
  final double monto;
  final DateTime fecha;

  const Gasto({
    required this.id,
    required this.titulo,
    required this.monto,
    required this.fecha,
  });

  @override
  List<Object?> get props => [id, titulo, monto, fecha];
}
