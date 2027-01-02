import 'package:attention/gui/widgets/attention_button.dart';
import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/cpt/activity_cpt.dart';

class ActivityCptGamePage extends StatefulWidget {
  final ActivityCpt activity;

  const ActivityCptGamePage({super.key, required this.activity});

  @override
  State<ActivityCptGamePage> createState() => _ActivityCptGamePageState();
}

class _ActivityCptGamePageState extends State<ActivityCptGamePage> {
  final Stopwatch stopwatch = Stopwatch();

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    stopwatch.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    startTimer();
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text(
              "Set ${widget.activity.currentSet + 1} Trial ${widget.activity.currentTrial + 1}",
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 20,
                  children: [
                    Text(
                      "Press the button when the",
                      style: TextStyle(fontSize: 20),
                    ),
                    Icon(
                      widget.activity.iconSets[widget.activity.currentSet],
                      size: 60,
                    ),
                  ],
                ),
                Text(
                  "appears on the screen.",
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          ],
        ),
        AttentionButton(
          type: ButtonType.secondary,
          size: Size(400, 400),
          iconSize: 300,
          onPressed: () {
            widget.activity.submitAnswer(stopwatch.elapsed);
          },
          child: widget.activity.trials[widget.activity.currentTrialIndex].icon,
        ),
        Column(),
      ],
    );
  }

  void startTimer() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      stopwatch
        ..reset()
        ..start();
    });
  }
}
