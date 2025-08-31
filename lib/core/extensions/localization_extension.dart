import 'package:flixplore/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension AppLocalizationsExtension on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this)!;
}
