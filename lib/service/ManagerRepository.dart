// lib/services/manager_repository.dart
import '../models/product_manager.dart';

class ManagerRepository {
  final Map<String, ProductManager> _managers = {};

  void loadManagers(List<dynamic> managersJson) {
    _managers.clear();
    for (var managerJson in managersJson) {
      final manager = ProductManager.fromJson(managerJson);
      _managers[manager.id] = manager;
    }
  }

  ProductManager? getManager(String id) {
    return _managers[id];
  }
}
