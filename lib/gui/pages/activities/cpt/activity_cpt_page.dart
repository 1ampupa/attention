import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:attention/core/providers/app_state_data_provider.dart';
import 'package:attention/core/activities/activity.dart';
import 'package:attention/core/activities/cpt/activity_cpt.dart';

import 'package:attention/gui/pages/activities/cpt/activity_cpt_game_page.dart';
import 'package:attention/gui/pages/activities/cpt/activity_cpt_prepare_page.dart';
import 'package:attention/gui/pages/activities/cpt/activity_cpt_result_page.dart';
import 'package:attention/gui/pages/activities/cpt/activity_cpt_tutorial_page.dart';
import 'package:attention/gui/pages/countdown_page.dart';

class ActivityCptPage extends ConsumerStatefulWidget {
  const ActivityCptPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ActivityCptPageState();
}

class _ActivityCptPageState
    extends ConsumerState<ActivityCptPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final activity =
          ref.read(appStateDataProvider).session!.currentActivity
              as ActivityCpt;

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
            as ActivityCpt;

    if (activity.currentState == ActivityState.tutorial) {
      return Expanded(
        child: ActivityCptTutorialPage(
          activity: activity,
          onComplete: () => setState(() {}),
        ),
      );
    } else if (activity.currentState == ActivityState.prepare) {
      return Expanded(
        child: ActivityCptPreparePage(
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
      return Expanded(child: ActivityCptResultPage());
    } else {
      return Expanded(child: ActivityCptGamePage(activity: activity));
    }
  }
}
