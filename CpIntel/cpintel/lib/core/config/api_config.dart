import 'package:flutter/foundation.dart';

enum ApiEnvironment { development, staging, production }

class ApiConfig {
  const ApiConfig._();

  static const String baseUrlOverride = String.fromEnvironment('API_BASE_URL');

  static const ApiEnvironment environment = ApiEnvironment.development;

  static String get baseUrl {
    if (baseUrlOverride.isNotEmpty) {
      return baseUrlOverride;
    }

    switch (environment) {
      case ApiEnvironment.development:
        if (kIsWeb) return 'http://127.0.0.1:8080/api';
        switch (defaultTargetPlatform) {
          case TargetPlatform.android:
            return 'http://10.0.2.2:8080/api';
          case TargetPlatform.iOS:
          case TargetPlatform.macOS:
          case TargetPlatform.windows:
          case TargetPlatform.linux:
          case TargetPlatform.fuchsia:
            return 'http://127.0.0.1:8080/api';
        }
      case ApiEnvironment.staging:
        return 'https://staging.example.com/api';
      case ApiEnvironment.production:
        return 'https://api.example.com';
    }
  }
}
