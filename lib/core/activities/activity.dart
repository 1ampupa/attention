import 'dart:async';
import 'dart:ui';

import 'package:attention/core/activities/activity_result.dart';
import 'package:attention/core/activities/trial.dart';

enum ActivityState { tutorial, prepare, countdown, ingame, completed }

abstract class Activity {
  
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

  int currentSet = 0;
  int currentTrial = 0;
  int currentTrialIndex = 0;

  ActivityState currentState = ActivityState.tutorial;
  bool completed = false;

  // Methods

  void prepare();

  Future<ActivityResult> start();

  ActivityResult evaluate(List<Trial> trials);

  Activity({
    required this.id,
    required this.name,
    required this.setCount,
    required this.trialPerSet,
    this.durationPerTrial,
    this.result,
  });
  
}
