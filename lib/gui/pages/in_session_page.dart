import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:attention/core/activities/stroop_test/activity_stroop_test.dart';
import 'package:attention/core/providers/app_state_data_provider.dart';
import 'package:attention/core/activities/cpt/activity_cpt.dart';

import 'package:attention/gui/pages/activities/cpt/activity_cpt_page.dart';
import 'package:attention/gui/pages/activities/stroop_test/activity_stroop_test_page.dart';

class InSessionPage extends ConsumerWidget {
  const InSessionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${ref.read(appStateDataProvider).session?.currentActivity.name.toString()}"),
      ),
      body: SafeArea(
        minimum: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 20,
          children: [
            Builder(
              builder: (context) {
                final session = ref.read(appStateDataProvider).session;
                if (session == null) return fallbackPage("No session");

                final activity = session.currentActivity;

                return switch (activity) {
                  ActivityStroopTest _ => ActivityStroopTestPage(),
                  ActivityCpt _ => ActivityCptPage(),
                  _ => Expanded(child: fallbackPage("Unknown activity")),
                };
              },
            ),
          ],
        ),
      ),
    );
  }

  Column fallbackPage(String errorMessage) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [Center(child: Text(errorMessage))],
    );
  }
}
