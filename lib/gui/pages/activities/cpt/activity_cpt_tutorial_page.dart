import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/activity.dart';
import 'package:attention/core/activities/cpt/activity_cpt.dart';

class ActivityCptTutorialPage extends StatefulWidget {
  final ActivityCpt activity;
  final VoidCallback onComplete;

  const ActivityCptTutorialPage({
    super.key,
    required this.activity,
    required this.onComplete,
  });

  @override
  State<ActivityCptTutorialPage> createState() =>
      _ActivityCptTutorialPageState();
}

class _ActivityCptTutorialPageState
    extends State<ActivityCptTutorialPage> {
  final tutorialMaxPage = 2;

  int currentTutorialPage = 1;

  @override
  Widget build(BuildContext context) {
    return tutorialPage(widget.activity, currentTutorialPage);
  }

  Column tutorialPage(ActivityCpt activity, int page) {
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
                : _tutorialPage2()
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
          "lmao",
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }

  Column _tutorialPage2() {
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
