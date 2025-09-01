// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Flixplore';

  @override
  String get addedToFavorites => 'Added to Favorites';

  @override
  String get removedFromFavorites => 'Removed from Favorites';

  @override
  String get watchNow => 'Watch Now';

  @override
  String get nowPlaying => 'Now Playing';

  @override
  String get trending => 'Trending';

  @override
  String get favorites => 'Favorites';

  @override
  String get noDescriptionAvailable => 'No description available';
}
