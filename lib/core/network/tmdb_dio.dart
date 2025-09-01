import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

class TmdbDio {
  late final Dio dio;

  TmdbDio({required String apiReadAccessToken}) {
    dio = Dio();

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback = (X509Certificate cert, String host, int port) {
        return host.endsWith('.tmdb.org') || host == 'api.themoviedb.org';
      };
      return client;
    };

    dio.options.headers = {
      'Authorization': 'Bearer $apiReadAccessToken',
      'accept': 'application/json',
    };
  }
}
