import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/survey_controller.dart';
import 'controllers/theme_controller.dart';
import 'pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(SurveyController());
  Get.put(ThemeController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ThemeController themeCtrl = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => GetMaterialApp(
          title: "Encuesta GetX",
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: themeCtrl.theme,
          home: LoginPage(),
        ));
  }
}
