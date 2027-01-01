import 'dart:math';

import 'package:attention/core/activities/trial_response.dart';
import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/cpt/activity_result_cpt.dart';
import 'package:attention/core/activities/cpt/trial_cpt.dart';
import 'package:attention/core/activities/activity.dart';
import 'package:attention/core/activities/trial.dart';

class ActivityCpt extends Activity {

  final Random random;

  ActivityCpt({
    Random? random,
    super.id = "cpt",
    super.name = "Continuous Performance Test",
    super.setCount = 3,
    super.trialPerSet = 20,
  }) : random = random ?? Random();

  static const availableIcons = [
    Icons.pest_control,
    Icons.cruelty_free,
    Icons.park,
    Icons.bolt,
    Icons.shopping_bag,
    Icons.edit
  ];

  static const availableColours = [
    Colors.red,
    Colors.blue,
    Colors.yellow,
    Colors.green,
  ];

  List<IconData> iconSets = [];
  List<TrialCpt> trials = [];

  @override
  void prepare() {
    iconSets.clear();
    trials.clear();
    for (int i = 0; i < setCount; i++) {
      iconSets.add(availableIcons[random.nextInt(availableIcons.length)]);
    }
    _generateTrials();
  }

  void _generateTrials() {
    for (int i = 0; i < setCount; i++) {
      final targetIcon = iconSets[i];
      final distractorIcons = availableIcons
          .where((icon) => icon != targetIcon)
          .toList();
      List<TrialCpt> tempTrials = [];
      int correctAnswerCount = 5 + random.nextInt(trialPerSet - 4); // at least 5
      int incorrectAnswerCount = trialPerSet - correctAnswerCount;
      for (int j = 0; j < correctAnswerCount; j++) {
        Icon icon = Icon(
          targetIcon,
          color: availableColours[random.nextInt(availableColours.length)],
        );
        tempTrials.add(TrialCpt(
          icon: icon,
          isCorrect: true
        ));
      }
      for (int j = 0; j < incorrectAnswerCount; j++) {       
        Icon icon = Icon(
          distractorIcons[random.nextInt(distractorIcons.length)],
          color: availableColours[random.nextInt(availableColours.length)],
        );
        tempTrials.add(TrialCpt(
          icon: icon,
          isCorrect: false
        ));
      }

      tempTrials.shuffle();
      trials.addAll(tempTrials);
    }
  }

  @override
  Future<ActivityResultCpt> start() async {
    currentSet = 0;
    currentTrial = 0;
    currentTrialIndex = 0;
    for (int s = 0; s < setCount; s++) {
      await _runSet(s);
    }
    completed = true;
    return evaluate(trials);
  }

  Future<void> _runSet(int setIndex) async {
    for (int t = 0; t < trialPerSet; t++) {
      await _runTrial(setIndex, t);
    }

    if (setIndex < setCount - 1) {
      currentSet++;
      onSetCompleted?.call();
      await waitForNextSet();
    }
  }

  Future<void> _runTrial(int setIndex, int trialIndex) async {
    final index = setIndex * trialPerSet + trialIndex;
    final trial = trials[index];

    currentTrial = trialIndex;
    currentTrialIndex = index;
    onTrialChanged?.call();

    // Get user input
    TrialResponse response = await getUserInput();

    final TrialCpt completedTrial = trial.addResponse(response);
    trials[index] = completedTrial;
  }

  void submitAnswer(Duration reactionTime) {
    if (inputCompleter == null || inputCompleter!.isCompleted) {
      return;
    }

    inputCompleter!.complete(
      TrialResponse(answer: Colors.white, reactionTime: reactionTime, timedOut: false)
    );
  }

  @override
  ActivityResultCpt evaluate(List<Trial> trials) {
    return ActivityResultCpt(
      score: 0, accuracy: 0, averageReactionTime: 0, rtConsistency: 0, adjustedRtCv: 0
    );
  }

  @override
  ActivityResultCpt get result => evaluate(trials);
}
