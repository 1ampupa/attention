import 'package:attention/core/activities/trial.dart';
import 'package:attention/core/activities/trial_response.dart';
import 'package:material_ui/material_ui.dart';

class TrialCpt extends Trial {
  final Icon icon;
  final bool isCorrect;

  TrialCpt({
    super.response,
    required this.icon,
    required this.isCorrect,
  });

  @override
  TrialCpt addResponse(TrialResponse response) {
    return TrialCpt(icon: icon, isCorrect: isCorrect);
  }
}
