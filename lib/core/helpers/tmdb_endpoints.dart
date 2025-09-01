import 'package:flutter_dotenv/flutter_dotenv.dart';

class TmdbEndpoints {
  static final String baseUrl = dotenv.get('TMDB_BASE_URL');
  static final String imageUrl = dotenv.get('TMDB_BASE_IMAGE_URL');
}
