import '../app_config.dart';

class ProductionConfiguration extends AppConfig {
  ProductionConfiguration()
      : super(
          type: AppType.production,
          values:
              AppValues(apiUrl: 'http://192.168.2.149:8080/routinesapi'), //62778
        );
}
