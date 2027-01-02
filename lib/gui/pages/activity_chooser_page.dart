import 'package:attention/gui/widgets/attention_button.dart';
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
          spacing: 15,
          children: [
            Text("Choose an activity.", style: TextStyle(fontSize: 24)),
            AttentionButton(
              onPressed: null,
              size: Size(500, 50),
              textSize: 22,
              child: Text("Target Detection Test"),
            ),
            AttentionButton(
              onPressed: () async {
                final activity = ActivityCpt();

                ref.read(appStateDataProvider.notifier).setSession([activity]);
                ref
                    .read(appStateDataProvider.notifier)
                    .setState(AppState.inSession);
                activity.prepare();
                context.push('/practise/cpt');
              },
              size: Size(500, 50),
              textSize: 22,
              child: Text("Continuous Performance Test"),
            ),
            AttentionButton(
              onPressed: () async {
                final activity = ActivityStroopTest();

                ref.read(appStateDataProvider.notifier).setSession([activity]);
                ref
                    .read(appStateDataProvider.notifier)
                    .setState(AppState.inSession);
                activity.prepare();
                context.push('/practise/stroop');
              },
              size: Size(500, 50),
              textSize: 22,
              child: Text("Stroop Test"),
            ),
            AttentionButton(
              onPressed: null,
              size: Size(500, 50),
              textSize: 22,
              child: Text("Task switching Test"),
            ),
            AttentionButton(
              onPressed: null,
              size: Size(500, 50),
              textSize: 22,
              child: Text("Dual-task Test"),
            ),
          ],
        ),
      ),
    );
  }
}
