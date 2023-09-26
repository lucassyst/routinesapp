import '../app_config.dart';

class ProductionConfiguration extends AppConfig {
  ProductionConfiguration()
      : super(
          type: AppType.production,
          values:
              AppValues(apiUrl: 'http://localhost:8080/routinesapi'), //62778
        );
}
