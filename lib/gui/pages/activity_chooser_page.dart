import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';
import 'package:attention/core/activities/cpt/activity_cpt.dart';
import 'package:attention/core/enums/app_state.dart';
import 'package:attention/core/providers/app_state_data_provider.dart';

class ActivityChooserPage extends ConsumerWidget {
  const ActivityChooserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text("Practise mode")),
      body: SafeArea(
        minimum: EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 20,
          children: [
            Text("Choose an activity.", style: TextStyle(fontSize: 20)),
            ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                fixedSize: Size(500, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(
                "Target Detection Test",
                style: TextStyle(fontSize: 20),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final activity = ActivityCpt();

                ref.read(appStateDataProvider.notifier).setSession([activity]);
                ref
                    .read(appStateDataProvider.notifier)
                    .setState(AppState.inSession);
                activity.prepare();
                context.push('/practise/cpt');
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(500, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(
                "Continuous Performance Test",
                style: TextStyle(fontSize: 20),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final activity = ActivityStroopTest();

                ref.read(appStateDataProvider.notifier).setSession([activity]);
                ref
                    .read(appStateDataProvider.notifier)
                    .setState(AppState.inSession);
                activity.prepare();
                context.push('/practise/stroop');
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(500, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text("Stroop Test", style: TextStyle(fontSize: 20)),
            ),
            ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                fixedSize: Size(500, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(
                "Task switching Test",
                style: TextStyle(fontSize: 20),
              ),
            ),
            ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                fixedSize: Size(500, 50),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text("Dual-task Test", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
