import 'package:get/get.dart';
import '../models/user.dart';

class UserController extends GetxController {
  final users = <User>[].obs;

  // Usuario actual logueado
  final currentUser = Rxn<User>();

  void addUser(String name) {
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
    );
    users.add(newUser);
  }

  void removeUser(String id) {
    users.removeWhere((u) => u.id == id);
  }

  User? getUserById(String id) {
    try {
      return users.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  // 👇 Método que te faltaba
  void login(String name) {
    // Busca si ya existe
    final existingUser = users.firstWhereOrNull((u) => u.name == name);

    if (existingUser != null) {
      currentUser.value = existingUser;
    } else {
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
      );
      users.add(newUser);
      currentUser.value = newUser;
    }
  }

  void logout() {
    currentUser.value = null;
  }
}
