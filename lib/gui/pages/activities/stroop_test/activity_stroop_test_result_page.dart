import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:attention/core/enums/app_state.dart';
import 'package:attention/core/providers/app_state_data_provider.dart';
import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';

import 'package:attention/gui/widgets/reaction_time_chart.dart';

class ActivityStroopTestResultPage extends ConsumerStatefulWidget {

  const ActivityStroopTestResultPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ActivityStroopTestResultPageState();
}

class _ActivityStroopTestResultPageState extends ConsumerState<ActivityStroopTestResultPage> {

  @override
  Widget build(BuildContext context) {
    final activity = ref.read(appStateDataProvider).session?.activities[0] as ActivityStroopTest?;
    if (activity == null) throw StateError("No activity");
   
    final result = activity.result;
    if (result == null) throw StateError("No result");

    final double rtConsistencyAdjusted = 100 - result.rtConsistency;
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
                context.pushReplacement('/');
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text("Done", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ],
    );
  }
}
