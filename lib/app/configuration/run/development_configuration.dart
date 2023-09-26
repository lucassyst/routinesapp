import '../app_config.dart';

class DevelopmentConfiguration extends AppConfig {
  DevelopmentConfiguration()
      : super(
          type: AppType.development,
          values: AppValues(apiUrl: 'http://localhost:62778/routinesapi'),
        );
}
