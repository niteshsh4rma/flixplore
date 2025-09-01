import 'dart:io';

import 'package:flixplore/app.dart';
import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/core/di/di_options.dart';
import 'package:flixplore/core/network/custom_http_overrides.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set up custom HTTP overrides for SSL certificate handling
  HttpOverrides.global = CustomHttpOverrides();

  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    debugPrint("Could not load .env file: $e");
  }

  Di.init(
    DiOptions(
      apiReadAccessToken: dotenv.get('TMDB_API_KEY'),
    ),
  );

  runApp(const App());
}
