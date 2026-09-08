import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'router.dart';
import 'theme.dart';
import 'theme_controller.dart';

class SiApp extends ConsumerStatefulWidget {
  const SiApp({super.key, this.router});

  /// Injected in tests so we don't share a global GoRouter.
  final GoRouter? router;

  @override
  ConsumerState<SiApp> createState() => _SiAppState();
}

class _SiAppState extends ConsumerState<SiApp> {
  late final GoRouter _router = widget.router ?? createRouter();

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'SI — Superior Intelligence',
      debugShowCheckedModeBanner: false,
      theme: SiTheme.light(),
      darkTheme: SiTheme.dark(),
      themeMode: themeMode,
      routerConfig: _router,
    );
  }
}
