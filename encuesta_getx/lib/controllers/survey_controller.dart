import 'package:get/get.dart';
import '../models/survey.dart';

class SurveyController extends GetxController {
  // Lista reactiva de encuestas
  final surveys = <Survey>[].obs;

  // Respuestas: surveyId -> usuario -> {indexPregunta: respuesta}
  final responses = <String, Map<String, Map<int, String>>>{}.obs;

  Survey? getById(String id) {
    try {
      return surveys.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  void addSurvey(String title) {
    final newSurvey = Survey(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
    );
    surveys.add(newSurvey);
  }

  void addQuestion(String surveyId, String question) {
    final i = surveys.indexWhere((s) => s.id == surveyId);
    if (i == -1) return;
    final s = surveys[i];
    surveys[i] = s.copyWith(questions: [...s.questions, question]);
  }

  void toggleActive(String id) {
    final i = surveys.indexWhere((s) => s.id == id);
    if (i == -1) return;
    final s = surveys[i];
    surveys[i] = s.copyWith(active: !s.active);
  }

  void deleteSurvey(String id) {
    surveys.removeWhere((s) => s.id == id);
    responses.remove(id);
  }

  /// 🔹 Nuevo: guardar respuestas de un usuario
  void saveResponses(String surveyId, String userName, Map<int, String> answers) {
    final survey = getById(surveyId);
    if (survey == null) return;

    responses.putIfAbsent(surveyId, () => {});
    responses[surveyId]![userName] = answers;
  }

  /// 🔹 Nuevo: obtener estadísticas de una encuesta
  Map<int, Map<String, int>> getStats(String surveyId) {
    final surveyResponses = responses[surveyId];
    if (surveyResponses == null) return {};

    final Map<int, Map<String, int>> stats = {};

    for (var userAnswers in surveyResponses.values) {
      userAnswers.forEach((qIndex, resp) {
        stats.putIfAbsent(qIndex, () => {});
        stats[qIndex]![resp] = (stats[qIndex]![resp] ?? 0) + 1;
      });
    }

    return stats;
  }
}
