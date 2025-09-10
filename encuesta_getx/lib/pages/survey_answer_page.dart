import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/survey_controller.dart';
import '../controllers/user_controller.dart';

class SurveyAnswerPage extends StatelessWidget {
  final SurveyController ctrl = Get.find<SurveyController>();
  final UserController userCtrl = Get.find<UserController>();
  late final String surveyId;

  SurveyAnswerPage({super.key}) {
    surveyId = Get.arguments;
  }

  @override
  Widget build(BuildContext context) {
    final survey = ctrl.getById(surveyId);

    if (survey == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Responder")),
        body: Center(child: Text("Encuesta no encontrada")),
      );
    }

    final answers = <int, String>{}.obs;

    return Scaffold(
      appBar: AppBar(title: Text("Responde: ${survey.title}")),
      body: Obx(() => ListView.builder(
            itemCount: survey.questions.length,
            itemBuilder: (context, index) {
              final q = survey.questions[index];
              return Card(
                child: Column(
                  children: [
                    ListTile(title: Text(q)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: ["Sí", "No"].map((opt) {
                        return ChoiceChip(
                          label: Text(opt),
                          selected: answers[index] == opt,
                          onSelected: (_) => answers[index] = opt,
                        );
                      }).toList(),
                    )
                  ],
                ),
              );
            },
          )),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.check),
        onPressed: () {
          ctrl.saveResponses(surveyId, userCtrl.currentUser.value!.name, answers);
          Get.back();
        },
      ),
    );
  }
}
