import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gasto_provider.dart';

class AddGastoScreen extends StatefulWidget {
  const AddGastoScreen({super.key});

  @override
  State<AddGastoScreen> createState() => _AddGastoScreenState();
}

class _AddGastoScreenState extends State<AddGastoScreen> {
  final _tituloController = TextEditingController();
  final _montoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Gasto')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _tituloController,
              decoration: const InputDecoration(labelText: 'Descripción'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _montoController,
              decoration: const InputDecoration(labelText: 'Monto'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final titulo = _tituloController.text;
                final monto = double.tryParse(_montoController.text) ?? 0;

                if (titulo.isNotEmpty && monto > 0) {
                  // Llamar al provider para guardar
                  context.read<GastoProvider>().addGasto(titulo, monto);
                  Navigator.pop(context); // Volver atrás
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Datos inválidos")));
                }
              },
              child: const Text("Guardar Gasto"),
            )
          ],
        ),
      ),
    );
  }
}
