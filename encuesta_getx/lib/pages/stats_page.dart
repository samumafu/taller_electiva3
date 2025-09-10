import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/survey_controller.dart';

class StatsPage extends StatelessWidget {
  final SurveyController ctrl = Get.find<SurveyController>();
  final String surveyId;

  StatsPage({super.key, required this.surveyId});

  @override
  Widget build(BuildContext context) {
    final survey = ctrl.getById(surveyId);
    if (survey == null) return Scaffold(body: Center(child: Text("No encontrada")));

    return Scaffold(
      appBar: AppBar(title: Text("Resultados - ${survey.title}")),
      body: Obx(() {
        final stats = ctrl.getStats(surveyId);
        if (stats.isEmpty) return Center(child: Text("Aún sin respuestas"));

        return ListView(
          children: survey.questions.asMap().entries.map((e) {
            final index = e.key;
            final q = e.value;
            final data = stats[index] ?? {};
            return ListTile(
              title: Text(q),
              subtitle: Text("Sí: ${data['Sí'] ?? 0}, No: ${data['No'] ?? 0}"),
            );
          }).toList(),
        );
      }),
    );
  }
}
