import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/survey_controller.dart';
import 'survey_detail_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SurveyController ctrl = Get.find<SurveyController>();
  final TextEditingController _titleC = TextEditingController();

  @override
  void dispose() {
    _titleC.dispose();
    super.dispose();
  }

  void _showAddSurveyDialog() {
    _titleC.clear();
    Get.dialog(AlertDialog(
      title: Text('Nueva encuesta'),
      content: TextField(
        controller: _titleC,
        decoration: InputDecoration(labelText: 'Título'),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: Text('Cancelar')),
        ElevatedButton(
          onPressed: () {
            final t = _titleC.text.trim();
            if (t.isEmpty) return;
            ctrl.addSurvey(t);
            Get.back();
          },
          child: Text('Crear'),
        ),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Encuestas Dinámicas (GetX)'),
      ),
      body: Obx(
        () {
          final list = ctrl.surveys;
          if (list.isEmpty) {
            return Center(child: Text('No hay encuestas. Presiona + para crear una.'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final s = list[index];
              return ListTile(
                title: Text(s.title),
                subtitle: Text('${s.questions.length} preguntas'),
                leading: Icon(Icons.assignment),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Switch(value: s.active, onChanged: (_) => ctrl.toggleActive(s.id)),
                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => ctrl.deleteSurvey(s.id),
                    ),
                  ],
                ),
                onTap: () => Get.to(() => SurveyDetailPage(), arguments: s.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: _showAddSurveyDialog,
      ),
    );
  }
}
