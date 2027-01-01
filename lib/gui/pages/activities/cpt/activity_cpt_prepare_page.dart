import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/cpt/activity_cpt.dart';

class ActivityCptPreparePage extends StatelessWidget {
  final ActivityCpt activity;
  final VoidCallback onTutorial;
  final VoidCallback onStart;

  const ActivityCptPreparePage({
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
                Text(
                  "Instruction",
                  style: TextStyle(fontSize: 24),
                ),
                Divider(thickness: 0.25, height: 1,),
                Text(
                  "A. See tutorial for more information.",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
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
                child: Text(
                  activity.currentSet == 0 ? "Start" : "Continue",
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
