import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:attention/core/enums/app_state.dart';
import 'package:attention/core/providers/app_state_data_provider.dart';
import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';

import 'package:attention/core/activities/stroop_test/activity_result_stroop_test.dart';
import 'package:attention/gui/widgets/reaction_time_chart.dart';

class ActivityStroopTestResultPage extends ConsumerStatefulWidget {
  const ActivityStroopTestResultPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ActivityStroopTestResultPageState();
}

class _ActivityStroopTestResultPageState
    extends ConsumerState<ActivityStroopTestResultPage> {
  final resultMaxPage = 2;
  int currentResultPage = 1;

  @override
  Widget build(BuildContext context) {
    final activity =
        ref.read(appStateDataProvider).session?.activities[0]
            as ActivityStroopTest?;
    if (activity == null) throw StateError("No activity");

    final result = activity.result as ActivityResultStroopTest?;
    if (result == null) throw StateError("No result");

    return resultPage(activity, result, currentResultPage);
  }

  Column resultPage(
    ActivityStroopTest activity,
    ActivityResultStroopTest result,
    int page,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 20,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 15,
          children: [
            Text("RESULT", style: TextStyle(fontFamily: "Anton", fontSize: 50)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("Stroop Test", style: TextStyle(fontSize: 20)),
                Text(
                  "Page $page of $resultMaxPage",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
        Expanded(
          child: Center(
            child: page == 1
                ? _resultPage1(activity, result)
                : _resultPage2(activity, result),
          ),
        ),

        const SizedBox(height: 20),

        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: currentResultPage > 1
                    ? () {
                        setState(() {
                          currentResultPage--;
                        });
                      }
                    : null,
                style: OutlinedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                ),
                child: Text("Back", style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (page != resultMaxPage) {
                      currentResultPage++;
                    } else {
                      setState(() {
                        ref
                            .read(appStateDataProvider.notifier)
                            .setState(AppState.home);
                        context.pushReplacement('/');
                      });
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.secondary,
                ),
                child: Text(
                  page != resultMaxPage ? "Next" : "Done",
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Column _resultPage1(
    ActivityStroopTest activity,
    ActivityResultStroopTest result,
  ) {
    List<int> reactionTimeData = [];

    for (var trial in activity.trials) {
      reactionTimeData.add(trial.response!.reactionTime!.inMilliseconds);
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text("Performance Summary", style: TextStyle(fontSize: 24)),
                Divider(height: 5, thickness: 0.25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Answer Accuracy", style: TextStyle(fontSize: 18)),
                    Text(
                      "${result.accuracy.toStringAsFixed(2)}% (${result.correct}/${activity.trials.length})",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Average Reaction Time",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "${result.averageReactionTime.toStringAsFixed(2)} ms",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Reaction Time Consistency",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "${result.adjustedRtCv.toStringAsFixed(2)}%",
                      style: TextStyle(fontSize: 16)
                    ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text("Reaction Time Graph", style: TextStyle(fontSize: 24)),
                Divider(height: 5, thickness: 0.25),
                ReactionTimeChart(reactionTimes: reactionTimeData),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Column _resultPage2(
    ActivityStroopTest activity,
    ActivityResultStroopTest result,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Center(
          child: Text(
            "FINAL SCORE",
            style: TextStyle(fontFamily: "Anton", fontSize: 35),
          ),
        ),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 300,
              child: CircularProgressIndicator(
                value: result.score.toDouble() / 100,
                color: Colors.green,
                backgroundColor: Theme.of(context).colorScheme.onSecondary,
                strokeWidth: 50,
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${result.score}',
                  style: const TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('/ 100', style: const TextStyle(fontSize: 30)),
              ],
            ),
          ],
        ),
        TextButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) {
                return AlertDialog(
                  title: Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("Stroop Test", style: TextStyle(fontSize: 20)),
                      Text("Score Calculation", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Stroop test score is calculated by three data:"),
                      Text("1. Accuracy (50%)"),
                      Text("2. Average Reaction Time (25%)"),
                      Text("3. Reaction Time Consistency (25%)"),
                    ],
                  ),
                  actions: [
                    FilledButton(
                      onPressed: () => context.pop(false),
                      child: Text("Okay"),
                    ),
                  ],
                );
              },
            );
          },
          child: Text("Wonder how score is calculated?"),
        ),
      ],
    );
  }
}
