abstract class Routeable {
  static String get path {
    throw UnimplementedError();
  }

  static String get name {
    throw UnimplementedError();
  }
}

abstract class Indexable {
  static int get index {
    throw UnimplementedError();
  }
}

class RootRoute implements Routeable {
  static String get path => '/';
  static String get name => 'Root';
}

class HomeRoute implements Routeable, Indexable {
  static String get path => '/home';
  static String get name => 'Home';

  static int get index => 0;
}

class SearchRoute implements Routeable, Indexable {
  static String get path => '/search';
  static String get name => 'Search';

  static int get index => 1;
}

class FavoritesRoute implements Routeable, Indexable {
  static String get path => '/favorites';
  static String get name => 'Favorites';

  static int get index => 2;
}

class SettingsRoute implements Routeable, Indexable {
  static String get path => '/settings';
  static String get name => 'Settings';

  static int get index => 3;
}

class DetailsRoute implements Routeable {
  static String get path => '/details';
  static String get name => 'Details';
}
