import '../app_config.dart';

class StageConfiguration extends AppConfig {
  StageConfiguration()
      : super(
          type: AppType.stage,
          values:
              AppValues(apiUrl: 'http://localhost:62778/routinesapi'),
        );
}
