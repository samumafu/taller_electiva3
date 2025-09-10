import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';
import 'home_page.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController nameC = TextEditingController();
  final UserController userCtrl = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Bienvenido", style: TextStyle(fontSize: 24)),
            TextField(
              controller: nameC,
              decoration: InputDecoration(labelText: "Tu nombre"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (nameC.text.trim().isEmpty) return;
                userCtrl.login(nameC.text.trim());
                Get.offAll(() => HomePage());
              },
              child: Text("Entrar"),
            )
          ],
        ),
      ),
    );
  }
}
