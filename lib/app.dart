import 'package:flixplore/core/extensions/localization_extension.dart';
import 'package:flixplore/core/routing/app_router.dart';
import 'package:flixplore/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flixplore',
      theme: ThemeData.dark(),
      onGenerateTitle: (context) => context.loc.appName,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: AppRouter.router,
    );
  }
}
