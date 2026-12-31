import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';

class ActivityStroopTestPreparePage extends StatelessWidget {

  final ActivityStroopTest activity;
  final VoidCallback onTutorial;
  final VoidCallback onStart;

  const ActivityStroopTestPreparePage({
    super.key,
    required this.activity,
    required this.onTutorial,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 20,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text(
                  "Prepare for the next set",
                  style: TextStyle(fontSize: 16),
                ),
                Row(
                  spacing: 15,
                  children: [
                    Text(
                      "SET ${(activity.currentSet + 1).toString()}/${(activity.setCount).toString()}",
                      style: TextStyle(fontSize: 30),
                    ),
                    Text(
                      "${(activity.trialPerSet).toString()} trials",
                      style: TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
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
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onTutorial,
                style: OutlinedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                ),
                child: Text("Tutorial", style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: ElevatedButton(
                onPressed: onStart,
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.secondary,
                ),
                child: Text(activity.currentSet == 0 ? "Start" : "Continue", style: const TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
