import 'package:hive/hive.dart';
import '../models/gasto_model.dart';

class LocalDataSource {
  static const String boxName = 'gastosBox';

  Future<void> addGasto(GastoModel gasto) async {
    final box = await Hive.openBox<GastoModel>(boxName);
    await box.put(gasto.id, gasto); // Guardamos usando el ID como clave
  }

  Future<List<GastoModel>> getGastos() async {
    final box = await Hive.openBox<GastoModel>(boxName);
    return box.values.toList();
  }

  Future<void> deleteGasto(String id) async {
    final box = await Hive.openBox<GastoModel>(boxName);
    await box.delete(id);
  }
}
