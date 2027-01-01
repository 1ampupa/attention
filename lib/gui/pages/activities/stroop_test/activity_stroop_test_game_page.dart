import 'package:material_ui/material_ui.dart';

import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';

class ActivityStroopTestGamePage extends StatefulWidget {
  final ActivityStroopTest activity;

  const ActivityStroopTestGamePage({super.key, required this.activity});

  @override
  State<ActivityStroopTestGamePage> createState() =>
      _ActivityStroopTestGamePageState();
}

class _ActivityStroopTestGamePageState
    extends State<ActivityStroopTestGamePage> {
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
        Text(
          "Set ${widget.activity.currentSet + 1} Trial ${widget.activity.currentTrial + 1}",
        ),
        Container(
          constraints: BoxConstraints.tight(Size(300, 150)),
          child: Center(
            child: Text(
              "${widget.activity.colorsName[widget.activity.trials[widget.activity.currentTrialIndex].wordColor]}",
              style: TextStyle(
                color: widget.activity.trials[widget.activity.currentTrialIndex].displayColor,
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
              for (Color color in widget.activity.colorSets[widget.activity.currentSet])
                ElevatedButton(
                  onPressed: () {
                    widget.activity.submitAnswer(color, stopwatch.elapsed);
                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(300, 50),
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    foregroundColor: Theme.of(context).colorScheme.tertiary,
                  ),
                  child: Text(
                    "${widget.activity.colorsName[color]}",
                    style: TextStyle(fontSize: 24),
                  ),
                ),
            ],
          ),
        ),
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
