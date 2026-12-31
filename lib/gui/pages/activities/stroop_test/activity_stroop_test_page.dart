import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:attention/core/enums/app_state.dart';
import 'package:attention/core/providers/app_state_data_provider.dart';
import 'package:attention/core/activities/stroop_test/activity_result_stroop_test.dart';
import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';
import 'package:attention/core/activities/stroop_test/trial_stroop_test.dart';

import 'package:attention/gui/pages/countdown_page.dart';
import 'package:attention/gui/widgets/reaction_time_chart.dart';

class ActivityStroopTestPage extends ConsumerStatefulWidget {
  const ActivityStroopTestPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ActivityStroopTestPageState();
}

class _ActivityStroopTestPageState
    extends ConsumerState<ActivityStroopTestPage> {
  int currentTutorialPage = 1;
  final tutorialMaxPage = 3;

  @override
  Widget build(BuildContext context) {
    final activity =
        ref.read(appStateDataProvider).session?.currentActivity
            as ActivityStroopTest;

    if (activity.state == ActivityStateStroopTest.tutorial) {
      return tutorialPage(activity, currentTutorialPage);
    } else if (activity.state == ActivityStateStroopTest.prepare) {
      return preparePage(activity);
    } else if (activity.state == ActivityStateStroopTest.countdown) {
      return CountdownPage(
        onComplete: () {
          setState(() {
            activity.state = ActivityStateStroopTest.ingame;
          });
        },
      );
    } else if (activity.isCompleted) {
      return resultPage(activity);
    } else {
      return gamePage(activity);
    }
  }

  Column tutorialPage(ActivityStroopTest activity, int page) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 20,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 15,
          children: [
            Text(
              "TUTORIAL",
              style: TextStyle(fontFamily: "Anton", fontSize: 40),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("Stroop Test", style: TextStyle(fontSize: 20)),
                Text(
                  "Page $page of $tutorialMaxPage",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
        if (page == 1) _tutorialPage1(),
        if (page == 2) _tutorialPage2(activity),
        if (page == 3) _tutorialPage3(),
        ElevatedButton(
          onPressed: () {
            setState(() {
              if (page != tutorialMaxPage) {
                currentTutorialPage++;
              } else {
                activity.state = ActivityStateStroopTest.prepare;
                currentTutorialPage = 1;
              }
            });
          },
          style: ElevatedButton.styleFrom(
            fixedSize: Size(300, 50),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.secondary,
          ),
          child: Text(
            page == tutorialMaxPage ? "CONTINUE" : "NEXT",
            style: TextStyle(fontFamily: "Anton", fontSize: 30),
          ),
        ),
      ],
    );
  }

  Column _tutorialPage1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 20,
      children: [
        Text(
          "Stroop Test is designed to evaluate your Selective attention skill that means you can focus on certain information while discarding irreverent one.",
          style: TextStyle(fontSize: 16),
        ),
        Text(
          "In this test, you have distinguish the colour you read and actually see on the screen.",
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }

  Column _tutorialPage2(ActivityStroopTest activity) {
    TrialStroopTest exampleTrial = activity.generateTutorialExample();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 20,
      children: [
        Text("For example", style: TextStyle(fontSize: 20)),
        Container(
          constraints: BoxConstraints.tight(Size(300, 150)),
          child: Center(
            child: Text(
              "${activity.colorsName[exampleTrial.wordColor]}",
              style: TextStyle(
                color: exampleTrial.displayColor,
                fontFamily: "Anton",
                fontSize: 60,
              ),
            ),
          ),
        ),
        Text(
          "For this example, you have to answer\n${activity.colorsName[exampleTrial.displayColor]} in order to get a point.",
          style: TextStyle(fontSize: 20),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              exampleTrial = activity.generateTutorialExample();
            });
          },
          style: ElevatedButton.styleFrom(
            fixedSize: Size(300, 50),
            backgroundColor: Theme.of(context).colorScheme.secondary,
            foregroundColor: Theme.of(context).colorScheme.tertiary,
          ),
          child: Text("New example", style: TextStyle(fontSize: 24)),
        ),
      ],
    );
  }

  Column _tutorialPage3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 20,
      children: [
        Text(
          "In this test. It will record your accuracy, and reaction time to calculate the socre.",
          style: TextStyle(fontSize: 16),
        ),
        Text(
          "Do your best and good luck.",
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }

  Column preparePage(ActivityStroopTest activity) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 20,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Row(
              spacing: 15,
              children: [
                Text(
                  "SET ${(activity.currentSet + 1).toString()}/${(activity.setCount).toString()}",
                  style: TextStyle(fontSize: 30),
                ),
                Text(
                  "${(activity.trialPerSet).toString()} trials",
                  style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
                ),
              ],
            ),
            Text(
              "Remember these set of buttons.\nThis ensure more accurate result of the test.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
        SizedBox(
          height: 250,
          child: Column(
            spacing: 10,
            children: [
              for (Color color in activity.colorSets[activity.currentSet])
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(300, 50),
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    foregroundColor: Theme.of(context).colorScheme.tertiary,
                  ),
                  child: Text(
                    "${activity.colorsName[color]}",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
            ],
          ),
        ),
        Text("Once you're ready, press START"),
        Column(
          spacing: 10,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  activity.state = ActivityStateStroopTest.tutorial;
                });
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 50),
                backgroundColor: Theme.of(context).colorScheme.secondary,
                foregroundColor: Theme.of(context).colorScheme.tertiary,
              ),
              child: Text(
                "TUTORIAL",
                style: TextStyle(fontFamily: "Anton", fontSize: 30),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  activity.state = ActivityStateStroopTest.countdown;
                });
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(
                "START",
                style: TextStyle(fontFamily: "Anton", fontSize: 30),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Column gamePage(ActivityStroopTest activity) {
    final stopwatch = Stopwatch()..start();
    return Column(
      spacing: 10,
      children: [
        Text(
          "Set ${activity.currentSet + 1} Trial ${activity.currentTrial + 1}",
        ),
        Container(
          constraints: BoxConstraints.tight(Size(300, 150)),
          child: Center(
            child: Text(
              "${activity.colorsName[activity.trials[activity.currentTrialIndex].wordColor]}",
              style: TextStyle(
                color: activity.trials[activity.currentTrialIndex].displayColor,
                fontFamily: "Anton",
                fontSize: 60,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 250,
          child: Column(
            spacing: 10,
            children: [
              for (Color color in activity.colorSets[activity.currentSet])
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      activity.submitAnswer(color, stopwatch.elapsed);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(300, 50),
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    foregroundColor: Theme.of(context).colorScheme.tertiary,
                  ),
                  child: Text(
                    "${activity.colorsName[color]}",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  // Stroop Test Result Page
  Column resultPage(ActivityStroopTest activity) {
    final ActivityResultStroopTest? result = activity.result;
    if (result == null) {
      throw StateError("There's no result of this activity");
    }
    final double rtConsistencyAdjusted = 100 - (result.rtConsistency * 100);
    List<int> reactionTimeData = [];
    for (var trial in activity.trials) {
      reactionTimeData.add(trial.response!.reactionTime!.inMilliseconds);
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 150,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("RESULT", style: TextStyle(fontFamily: "Anton", fontSize: 50)),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Answer Accuracy"),
                Text(
                  "${result.accuracy.toStringAsPrecision(4)}% (${result.correct}/${activity.trials.length})",
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Average Reaction Time"),
                Text("${result.averageReactionTime.toStringAsPrecision(5)} ms"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Reaction Time Consistency"),
                Text("${rtConsistencyAdjusted.toStringAsPrecision(4)}%"),
              ],
            ),
            ReactionTimeChart(reactionTimes: reactionTimeData),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  ref
                      .read(appStateDataProvider.notifier)
                      .setState(AppState.home);
                });
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(
                "CONTINUE",
                style: TextStyle(fontSize: 30, fontFamily: "Anton"),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
