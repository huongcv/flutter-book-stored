import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get baseUrl => dotenv.env['BASE_URL'] ?? '';
  static String get apiKey => dotenv.env['API_KEY'] ?? '';
  static int get timeout => int.parse(dotenv.env['TIMEOUT'] ?? '30000');

  static Future<void> loadEnv(String fileName) async {
    await dotenv.load(fileName: fileName);
  }
}