import 'package:attention/gui/widgets/attention_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:attention/core/audio/sound_service.dart';
import 'package:attention/core/enums/app_state.dart';
import 'package:attention/core/providers/app_state_data_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  String get greetMessage {
    DateTime time = DateTime.now();
    if (time.hour >= 0 && time.hour <= 12) {
      return "Good morning";
    } else if (time.hour >= 13 && time.hour <= 17) {
      return "Good afternoon";
    } else if (time.hour >= 18 && time.hour <= 23) {
      return "Good evening";
    } else {
      return "Hello";
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appStateData = ref.read(appStateDataProvider);
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Column(
              spacing: 10,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    PopupMenuButton(
                      onSelected: (value) async {
                        if (value == "profile") {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              content: Text(
                                "You are ${ref.read(appStateDataProvider).user?.profile.displayName}",
                              ),
                              actions: [
                                AttentionButton(
                                  type: ButtonType.destructive,
                                  textSize: 15,
                                  size: Size(125, 35),
                                  onPressed: () => ref
                                      .read(appStateDataProvider.notifier)
                                      .resetUser(),
                                  child: Text("Reset user",),
                                ),
                              ],
                            ),
                          );
                        } else if (value == "settings") {
                        } else if (value == "about") {
                          showAboutDialog(context: context);
                        }
                      },
                      icon: const Icon(Icons.person),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        iconColor: Theme.of(context).colorScheme.secondary,
                      ),
                      itemBuilder: (BuildContext context) => [
                        const PopupMenuItem(
                          value: "profile",
                          child: Text("Profile"),
                        ),
                        const PopupMenuItem(
                          value: "settings",
                          child: Text("Settings"),
                        ),
                        const PopupMenuItem(
                          value: "about",
                          child: Text("About"),
                        ),
                      ],
                    ),
                    Text(
                      "$greetMessage, ${appStateData.user?.profile.displayName}.",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
                Divider(),
              ],
            ),
            Row(
              spacing: 10,
              children: [
                Text(
                  "AS SCORE",
                  style: TextStyle(fontFamily: "Anton", fontSize: 50),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 20,
                      children: [
                        Text(
                          appStateData.user?.metrics.currentASScore
                                  .toString() ??
                              "???",
                          style: TextStyle(fontSize: 35, fontFamily: "Anton"),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 5,
                children: [
                  Expanded(
                    child: AttentionButton(
                      onPressed: null,
                      borderSize: 15,                     
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ASSESS",
                            style: TextStyle(fontFamily: "Anton", fontSize: 65),
                          ),
                          Text(
                            "Evaluate your AS (Attention Score) using certain designed activities.\nEstimated time: 10 - 15 minutes",
                            style: TextStyle(
                              fontFamily: "IBM Plex Sans Thai",
                              fontSize: 16,                           
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: AttentionButton(
                      onPressed: () async {
                        ref
                            .read(appStateDataProvider.notifier)
                            .setState(AppState.selectActivity);
                        context.push('/practise');
                        await SoundService.playSoundEffect(Sound.uiClick);
                      },
                      borderSize: 15,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "PRACTISE",
                            style: TextStyle(fontFamily: "Anton", fontSize: 65),
                          ),
                          Text(
                            "Train an individual attention skill at anytime from anywhere without affecting your AS (Attention Score).\nEstimated time: 3 - 5 minutes",
                            style: TextStyle(
                              fontFamily: "IBM Plex Sans Thai",
                              fontSize: 16,                             
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
