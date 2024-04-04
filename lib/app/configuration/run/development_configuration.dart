import '../app_config.dart';

class DevelopmentConfiguration extends AppConfig {
  DevelopmentConfiguration()
      : super(
          type: AppType.development,
          values: AppValues(apiUrl: 'http://192.168.1.34:8080/routinesapi'),
        );
}
