import 'package:attention/core/activities/activity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:attention/core/providers/app_state_data_provider.dart';
import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';

import 'package:attention/gui/pages/activities/stroop_test/activity_stroop_test_game_page.dart';
import 'package:attention/gui/pages/activities/stroop_test/activity_stroop_test_result_page.dart';
import 'package:attention/gui/pages/activities/stroop_test/activity_stroop_test_prepare_page.dart';
import 'package:attention/gui/pages/activities/stroop_test/activity_stroop_test_tutorial_page.dart';
import 'package:attention/gui/pages/countdown_page.dart';

class ActivityStroopTestPage extends ConsumerStatefulWidget {
  const ActivityStroopTestPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ActivityStroopTestPageState();
}

class _ActivityStroopTestPageState
    extends ConsumerState<ActivityStroopTestPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final activity =
          ref.read(appStateDataProvider).session!.currentActivity
              as ActivityStroopTest;

      activity.onTrialChanged = () {
        if (!mounted) return;
        setState(() {});
      };

      activity.onSetCompleted = () {
        if (!mounted) return;
        setState(() {
          activity.currentState = ActivityState.prepare;
        });
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final activity =
        ref.read(appStateDataProvider).session?.currentActivity
            as ActivityStroopTest;

    if (activity.currentState == ActivityState.tutorial) {
      return Expanded(
        child: ActivityStroopTestTutorialPage(
          activity: activity,
          onComplete: () => setState(() {}),
        ),
      );
    } else if (activity.currentState == ActivityState.prepare) {
      return Expanded(
        child: ActivityStroopTestPreparePage(
          activity: activity,
          onTutorial: () => setState(() {
            activity.currentState = ActivityState.tutorial;
          }),
          onStart: () => setState(() {
            activity.currentState = ActivityState.countdown;
          }),
        ),
      );
    } else if (activity.currentState == ActivityState.countdown) {
      return Expanded(
        child: CountdownPage(
          onComplete: () async {
            setState(() {
              activity.currentState = ActivityState.ingame;
            });

            if (activity.currentTrial == 0) {
              await activity.start();
            } else {
              activity.continueToNextSet();
            }

            if (!mounted) return;

            setState(() {
              activity.currentState = ActivityState.completed;
            });
          },
        ),
      );
    } else if (activity.completed) {
      return Expanded(child: ActivityStroopTestResultPage());
    } else {
      return Expanded(child: ActivityStroopTestGamePage(activity: activity));
    }
  }
}
