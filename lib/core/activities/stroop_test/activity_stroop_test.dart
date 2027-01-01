import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/activity.dart';
import 'package:attention/core/activities/activity_result.dart';
import 'package:attention/core/activities/trial.dart';
import 'package:attention/core/activities/trial_response.dart';
import 'package:attention/core/activities/stroop_test/trial_stroop_test.dart';
import 'package:attention/core/activities/stroop_test/activity_result_stroop_test.dart';

class ActivityStroopTest extends Activity {

  final Random random;

  ActivityStroopTest({
    Random? random,
    ActivityStroopTest? result,
    super.id = "stroop",
    super.name = "Stroop Test",
    super.setCount = 3,
    super.trialPerSet = 5,
  }) : random = random ?? Random();

  // Stroop Test Variables

  static const List<Color> _allowedColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
  ];

  static final Map<Color, String> _colorsName = {
    Colors.red: "RED",
    Colors.orange: "ORANGE",
    Colors.yellow: "YELLOW",
    Colors.green: "GREEN",
    Colors.blue: "BLUE",
    Colors.purple: "PURPLE",
  };

  static final colorCount = 4;

  List<List<Color>> colorSets = [];
  List<TrialStroopTest> trials = [];

  Completer<TrialResponse<Color>>? _inputCompleter;

  Future<void> _waitForNextSet() async {
    nextSetCompleter = Completer<void>();
    await nextSetCompleter!.future;
  }

  void continueToNextSet() {
    if (nextSetCompleter == null || nextSetCompleter!.isCompleted) {
      return;
    }
    nextSetCompleter!.complete();
  }

  // Stroop Test score calculation standards
  static const double accuracyWeighting = 0.50;
  static const double averageRtWeighting = 0.25;
  static const double adjustedRtCvWeighting = 0.25;

  // Gameplay

  @override
  void prepare() {
    trials.clear();
    colorSets.clear();
    for (int i = 0; i < setCount; i++) {
      colorSets.add(_generateColorsSet(colorCount));
    }
    _generateTrials();
  }

  TrialStroopTest generateTutorialExample() {
    List<Color> colorsSet = _generateColorsSet(4);
    return TrialStroopTest(
      wordColor: colorsSet[random.nextInt(colorSets.length)],
      displayColor: colorsSet[random.nextInt(colorSets.length)],
    );
  }

  void _generateTrials() {
    for (int i = 0; i < setCount; i++) {
      for (int j = 0; j < trialPerSet; j++) {
        trials.add(
          TrialStroopTest(
            wordColor: colorSets[i][random.nextInt(colorSets[i].length)],
            displayColor: colorSets[i][random.nextInt(colorSets[i].length)],
          ),
        );
      }
    }
  }

  List<Color> _generateColorsSet(int amount) {
    final List<Color> shuffled = List.from(_allowedColors)..shuffle(random);
    return shuffled.take(amount).toList();
  }

  @override
  Future<ActivityResult> start() async {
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
      await _waitForNextSet();
    }
  }

  Future<void> _runTrial(int setIndex, int trialIndex) async {
    final index = setIndex * trialPerSet + trialIndex;
    final trial = trials[index];

    currentTrial = trialIndex;
    currentTrialIndex = index;
    onTrialChanged?.call();

    // Get user input
    TrialResponse<Color> response = await _getUserInput();

    final TrialStroopTest completedTrial = trial.addResponse(response);
    trials[index] = completedTrial;
  }

  Future<TrialResponse<Color>> _getUserInput() async {
    // Await UI response
    _inputCompleter = Completer<TrialResponse<Color>>();

    return _inputCompleter!.future;
  }

  void submitAnswer(Color answer, Duration reactionTime) {
    if (_inputCompleter == null || _inputCompleter!.isCompleted) {
      return;
    }

    _inputCompleter!.complete(
      TrialResponse<Color>(
        answer: answer,
        reactionTime: reactionTime,
        timedOut: false,
      ),
    );
  }

  @override
  ActivityResultStroopTest evaluate(List<Trial> trials) {
    int correct = 0;

    int score = 0;
    double accuracy = 0;
    double averageReactionTime = 0;
    double rtConsistency = 0;

    double rtVariance = 0;
    double rtStandardDeviation = 0;
    double rtCoefficientOfVariation = 0;
    double adjustedRtCv = 0;

    for (var trial in trials) {
      trial = trial as TrialStroopTest;
      final response = trial.response;

      if (response == null) throw StateError("Trial has no response");

      if (response.answer! == trial.displayColor) {
        correct++;
      }

      averageReactionTime += trial.response!.reactionTime!.inMilliseconds;
    }

    accuracy = (correct / trials.length) * 100;
    averageReactionTime /= trials.length;

    // Find CV for RT
    for (var trial in trials) {
      trial = trial as TrialStroopTest;
      final response = trial.response;

      if (response == null) throw StateError("Trial has no response");

      rtVariance += pow(
        (response.reactionTime!.inMilliseconds - averageReactionTime),
        2,
      );
    }

    rtStandardDeviation = sqrt(rtVariance / trials.length);
    rtCoefficientOfVariation =
        (rtStandardDeviation / averageReactionTime) * 100;

    rtConsistency = rtCoefficientOfVariation;

    adjustedRtCv = 100 - rtConsistency;

    // Calculate Score
    score = _calculateScore(accuracy, averageReactionTime, adjustedRtCv);

    return ActivityResultStroopTest(
      correct: correct,
      accuracy: accuracy,
      averageReactionTime: averageReactionTime,
      rtConsistency: rtConsistency,
      adjustedRtCv: adjustedRtCv,
      score: score,
    );
  }

  int _calculateScore(double accuracy, double averageRt, double adjustedRtCv) {
    /*
    Weighting: 
    Accuracy 50% averageRT 25% and adjustedRtCV 25%
    */

    int score;
    double accuracyScore;
    double averageRtScore;
    double adjustedRtCVScore;

    // Accuracy% Score
    accuracyScore = accuracy;

    // Average Reaction Time Score
    if (averageRt <= 300) {
      averageRtScore = 100;
    } else if (averageRt > 300 && averageRt <= 600) {
      averageRtScore = 75;
    } else if (averageRt > 600 && averageRt <= 1000) {
      averageRtScore = 50;
    } else if (averageRt > 1000 && averageRt <= 1500) {
      averageRtScore = 25;
    } else {
      averageRtScore = 0;
    }

    // Adjusted CV Score
    adjustedRtCVScore = adjustedRtCv;

    // Score
    score = ((accuracyWeighting * accuracyScore) 
          + (averageRtWeighting * averageRtScore) 
          + (adjustedRtCvWeighting * adjustedRtCVScore)).round();
    
    return score;
  }

  List<Color> get allowedColor => colorSets[currentSet];
  Map<Color, String> get colorsName => _colorsName;

  @override
  ActivityResult get result => evaluate(trials);
}
