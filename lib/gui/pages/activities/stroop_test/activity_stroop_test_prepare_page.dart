import 'package:attention/gui/widgets/attention_button.dart';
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 15,
                  children: [
                    Text(
                      "GET READY",
                      style: TextStyle(fontFamily: "Anton", fontSize: 50),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "SET ${(activity.currentSet + 1).toString()}/${(activity.setCount).toString()}",
                          style: TextStyle(fontSize: 20),
                        ),
                        Text(
                          "${(activity.trialPerSet).toString()} trials",
                          style: TextStyle(
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text("Instruction", style: TextStyle(fontSize: 24)),
                Divider(thickness: 0.25, height: 1),
                Text(
                  "Choose the correct colour from what see you see not from the text. See tutorial for more information.",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text("Tips", style: TextStyle(fontSize: 24)),
                Divider(thickness: 0.25, height: 1),
                Text(
                  "Remember these set of buttons. This ensure more accurate result of the test.",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
        SizedBox(
          height: 250,
          child: Column(
            spacing: 10,
            children: [
              for (Color color in activity.colorSets[activity.currentSet])
                AttentionButton(
                  type: ButtonType.secondary,
                  onPressed: () {},
                  size: Size(300, 50),
                  child: Text(
                    "${activity.colorsName[color]}",
                    style: TextStyle(fontSize: 24),
                  ),
                ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              child: AttentionButton(
                type: ButtonType.secondary,
                onPressed: onTutorial,
                child: Text("Tutorial"),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: AttentionButton(
                onPressed: onStart,
                child: Text(activity.currentSet == 0 ? "Start" : "Continue"),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
