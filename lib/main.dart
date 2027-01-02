import 'package:attention/core/audio/sound_service.dart';
import 'package:attention/gui/pages/activity_chooser_page.dart';
import 'package:attention/gui/pages/home_page.dart';
import 'package:attention/gui/pages/in_session_page.dart';
import 'package:attention/gui/pages/loading_page.dart';
import 'package:attention/gui/pages/register_page.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:attention/core/providers/app_state_data_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set portrait mode
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Sound system
  await SoundService.initialise();

  runApp(ProviderScope(child: AttentionApp()));
}

class AttentionApp extends ConsumerStatefulWidget {
  const AttentionApp({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AttentionAppState();
}

class _AttentionAppState extends ConsumerState<AttentionApp> {
  late final RouterRefreshNotifier _routerRefreshNotifier;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();

    _routerRefreshNotifier = RouterRefreshNotifier();

    // Router
    _router = GoRouter(
      initialLocation: '/loading',
      refreshListenable: _routerRefreshNotifier,

      redirect: (context, state) {
        final appStateData = ref.read(appStateDataProvider);

        if (!appStateData.initialised) {
          return '/loading';
        }

        if (appStateData.user == null) {
          return '/register';
        }

        if (state.matchedLocation == '/loading' ||
            state.matchedLocation == '/register') {
          return '/';
        }

        return null;
      },

      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomePage()),

        GoRoute(
          path: '/loading',
          builder: (context, state) => const LoadingPage(),
        ),

        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterPage(),
        ),

        GoRoute(
          path: '/practise',
          builder: (context, state) => const ActivityChooserPage(),
        ),

        GoRoute(
          path: '/practise/cpt',
          builder: (context, state) => const InSessionPage(),
        ),

        GoRoute(
          path: '/practise/stroop',
          builder: (context, state) => const InSessionPage(),
        ),
      ],
    );

    // AppStateData Listener
    ref.listenManual(appStateDataProvider, ((previous, next) {
      _routerRefreshNotifier.refresh();
    }));

    // Initialise user data
    Future.microtask(() async {
      if (!mounted) return;
      await ref.read(appStateDataProvider.notifier).initialise();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "Attention",

      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        fontFamily: 'IBM Plex Sans Thai',

        colorScheme: const ColorScheme.light(
          surface: Color(0xFFFFFFFF),
          primary: Color(0xFF7555FF),
          primaryContainer: Color(0xFFE5DEFF),
          onPrimary: Color(0xFFFFFFFF),
          secondary: Color(0xFF252033),
          secondaryContainer: Color(0xFFEAE6F5),
          onSecondary: Color(0xFFFFFFFF),
          tertiary: Color(0xFFF0EEFA),
          tertiaryContainer: Color(0xFFE5E1F0),
          onTertiary: Color(0xFF252033),
          onTertiaryContainer: Color(0xFF252033),
          error: Color(0xFFFF3C3C),
          onError: Color(0xFFFFFFFF)
        ),

        tooltipTheme: const TooltipThemeData(
          preferBelow: false,
          waitDuration: Duration(milliseconds: 500),
        ),

        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFF5F5F5),
          toolbarHeight: 50,
          child: Column(mainAxisSize: MainAxisSize.min),
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        fontFamily: 'IBM Plex Sans Thai',

        colorScheme: const ColorScheme.dark(
          surface: Color(0xFF151515),
          primary: Color(0xFF7555FF),
          primaryContainer: Color(0xFF7555FF),
          onPrimary: Color(0xFFDBE7FF),
          secondary: Color(0xFFDBE7FF),
          secondaryContainer: Color(0xFFDBE7FF),
          onSecondary: Color(0xFF151515),
          tertiary: Color(0xFF202020),
          tertiaryContainer: Color(0xFF202020),
          onTertiary: Color(0xFFDBE7FF),
          onTertiaryContainer: Color(0xFFDBE7FF),
          error: Color(0xFFFF3C3C),
          onError: Color(0xFFFFFFFF)
        ),

        tooltipTheme: const TooltipThemeData(
          preferBelow: false,
          waitDuration: Duration(milliseconds: 500),
        ),

        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          toolbarHeight: 50,
          child: Column(mainAxisSize: MainAxisSize.min),
        ),
      ),

      routerConfig: _router,
    );
  }
}

class RouterRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}
