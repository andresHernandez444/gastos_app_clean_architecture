import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gasto_provider.dart';
import 'add_gasto_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Cargar datos apenas inicia la pantalla
    Future.microtask(
        () => Provider.of<GastoProvider>(context, listen: false).loadGastos());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Gastos (Arquitectura Limpia)')),
      body: Consumer<GastoProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              // Tarjeta de Total
              Container(
                padding: const EdgeInsets.all(20),
                color: Colors.blue.shade100,
                width: double.infinity,
                child: Column(
                  children: [
                    const Text("Total Gastado", style: TextStyle(fontSize: 16)),
                    Text("\$${provider.total.toStringAsFixed(2)}",
                        style: const TextStyle(
                            fontSize: 32, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              // Lista de Gastos
              Expanded(
                child: provider.gastos.isEmpty
                    ? const Center(child: Text("No hay gastos aún"))
                    : ListView.builder(
                        itemCount: provider.gastos.length,
                        itemBuilder: (context, index) {
                          final gasto = provider.gastos[index];
                          return ListTile(
                            leading: const Icon(Icons.money_off),
                            title: Text(gasto.titulo),
                            subtitle:
                                Text(gasto.fecha.toString().split(' ')[0]),
                            trailing: Text("\$${gasto.monto}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddGastoScreen()),
          );
        },
      ),
    );
  }
}
