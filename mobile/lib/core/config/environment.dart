enum Environment { dev, staging, prod }

class EnvironmentConfig {
  static Environment _environment = Environment.dev;

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static String get fileName {
    switch (_environment) {
      case Environment.dev:
        return 'assets/config/.env.dev';
      case Environment.staging:
        return 'assets/config/.env.staging';
      case Environment.prod:
        return 'assets/config/.env.prod';
    }
  }

  static Environment get environment => _environment;
}