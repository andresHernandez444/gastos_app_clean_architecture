import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'data/models/gasto_model.dart';
import 'injection_container.dart' as di; // di = dependency injection
import 'presentation/providers/gasto_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar Hive (Base de datos)
  await Hive.initFlutter();
  Hive.registerAdapter(
      GastoModelAdapter()); // El adaptador generado automáticamente

  // Inicializar Inyección de Dependencias
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Aquí inyectamos el Provider en toda la app
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => di.sl<GastoProvider>()),
      ],
      child: MaterialApp(
        title: 'Gestor de Gastos',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
