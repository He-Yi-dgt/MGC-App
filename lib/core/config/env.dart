enum Environment { dev, prod }

class EnvConfig {
  static late Environment env;

  static String get baseUrl {
    switch (env) {
      case Environment.dev:
        return "http://localhost:3000/emp";
      case Environment.prod:
        return "https://fakeapi-prod.com/";
    }
  }
}
