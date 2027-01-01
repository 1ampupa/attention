import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/activity.dart';
import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';
import 'package:attention/core/activities/stroop_test/trial_stroop_test.dart';

class ActivityStroopTestTutorialPage extends StatefulWidget {
  final ActivityStroopTest activity;
  final VoidCallback onComplete;

  const ActivityStroopTestTutorialPage({
    super.key,
    required this.activity,
    required this.onComplete,
  });

  @override
  State<ActivityStroopTestTutorialPage> createState() =>
      _ActivityStroopTestTutorialPageState();
}

class _ActivityStroopTestTutorialPageState
    extends State<ActivityStroopTestTutorialPage> {
  final tutorialMaxPage = 3;

  int currentTutorialPage = 1;

  @override
  Widget build(BuildContext context) {
    return tutorialPage(widget.activity, currentTutorialPage);
  }

  Column tutorialPage(ActivityStroopTest activity, int page) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 20,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 15,
          children: [
            Text(
              "TUTORIAL",
              style: TextStyle(fontFamily: "Anton", fontSize: 50),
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
        Expanded(
          child: Center(
            child: page == 1
                ? _tutorialPage1()
                : page == 2
                ? _tutorialPage2(activity)
                : _tutorialPage3(),
          ),
        ),

        const SizedBox(height: 20),

        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: currentTutorialPage > 1
                    ? () {
                        setState(() {
                          currentTutorialPage--;
                        });
                      }
                    : () {
                        setState(() {
                          activity.currentState = ActivityState.prepare;
                          currentTutorialPage = 1;
                        });
                        widget.onComplete();
                      },
                style: OutlinedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                ),
                child: Text(
                  currentTutorialPage > 1 ? "Back" : "Skip",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (page != tutorialMaxPage) {
                      currentTutorialPage++;
                    } else {
                      activity.currentState = ActivityState.prepare;
                      currentTutorialPage = 1;
                      widget.onComplete();
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.secondary,
                ),
                child: Text(
                  page != tutorialMaxPage ? "Next" : "Continue",
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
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
        Text(
          "To score a point, choose the colour you see not from the text, see next page for examples.",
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
        Text("Example Trial", style: TextStyle(fontSize: 20)),
        SizedBox(height: 25),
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
        SizedBox(height: 25),
        Column(
          spacing: 10,
          children: [
            Text(
              "For this example, you have to answer",
              style: TextStyle(fontSize: 20),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 50),
                backgroundColor: Theme.of(context).colorScheme.secondary,
                foregroundColor: Theme.of(context).colorScheme.tertiary,
              ),
              child: Text(
                "${activity.colorsName[exampleTrial.displayColor]}",
                style: TextStyle(fontSize: 24),
              ),
            ),
            Text("in order to get a point.", style: TextStyle(fontSize: 20)),
          ],
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              exampleTrial = activity.generateTutorialExample();
            });
          },
          style: ElevatedButton.styleFrom(
            fixedSize: Size(200, 50),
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
          "This test will record your accuracy, reaction time and reaction time consistency to calculate the score.",
          style: TextStyle(fontSize: 16),
        ),
        Text("Do your best and good luck.", style: TextStyle(fontSize: 16)),
      ],
    );
  }
}
