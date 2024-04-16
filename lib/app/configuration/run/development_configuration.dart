import '../app_config.dart';

class DevelopmentConfiguration extends AppConfig {
  DevelopmentConfiguration()
      : super(
          type: AppType.development,
          values: AppValues(apiUrl: 'http://192.168.2.140:8080/routinesapi'),
        );
}
