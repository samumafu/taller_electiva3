import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/survey_controller.dart';

class SurveyDetailPage extends StatefulWidget {
  @override
  _SurveyDetailPageState createState() => _SurveyDetailPageState();
}

class _SurveyDetailPageState extends State<SurveyDetailPage> {
  final SurveyController ctrl = Get.find<SurveyController>();
  late final String surveyId;
  final TextEditingController _qC = TextEditingController();

  @override
  void initState() {
    super.initState();
    surveyId = Get.arguments ?? '';
  }

  @override
  void dispose() {
    _qC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final survey = ctrl.getById(surveyId);
      if (survey == null) {
        return Scaffold(
          appBar: AppBar(title: Text('Encuesta')),
          body: Center(child: Text('Encuesta no encontrada')),
        );
      }

      return Scaffold(
        appBar: AppBar(title: Text(survey.title)),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: survey.questions.length,
                itemBuilder: (context, index) {
                  final q = survey.questions[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(q),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _qC,
                      decoration: InputDecoration(hintText: 'Agregar nueva pregunta'),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () {
                      final text = _qC.text.trim();
                      if (text.isEmpty) return;
                      ctrl.addQuestion(surveyId, text);
                      _qC.clear();
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
