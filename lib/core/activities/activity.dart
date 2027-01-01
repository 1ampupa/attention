import 'dart:async';
import 'dart:ui';

import 'package:attention/core/activities/activity_result.dart';
import 'package:attention/core/activities/trial.dart';
import 'package:attention/core/activities/trial_response.dart';

enum ActivityState { tutorial, prepare, countdown, ingame, completed }

abstract class Activity {
  
  Activity({
    required this.id,
    required this.name,
    required this.setCount,
    required this.trialPerSet,
    this.durationPerTrial,
    this.result,
  });

  // Property

  final ActivityResult? result;
  final String id;
  final String name;
  final int setCount;
  final int trialPerSet;
  final Duration? durationPerTrial;

  VoidCallback? onTrialChanged;
  VoidCallback? onSetCompleted;

  Completer<void>? nextSetCompleter;
  Completer<TrialResponse<Color>>? inputCompleter;

  int currentSet = 0;
  int currentTrial = 0;
  int currentTrialIndex = 0;

  ActivityState currentState = ActivityState.tutorial;
  bool completed = false;

  // Methods

  Future<void> waitForNextSet() async {
    nextSetCompleter = Completer<void>();
    await nextSetCompleter!.future;
  }

  void continueToNextSet() {
    if (nextSetCompleter == null || nextSetCompleter!.isCompleted) {
      return;
    }
    nextSetCompleter!.complete();
  }

  void prepare();

  Future<ActivityResult> start();

  ActivityResult evaluate(List<Trial> trials);

  Future<TrialResponse<Color>> getUserInput() async {
    // Await UI response
    inputCompleter = Completer<TrialResponse<Color>>();

    return inputCompleter!.future;
  }

}
