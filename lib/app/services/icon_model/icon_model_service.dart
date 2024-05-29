import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/icon_model/icon_model.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/icon_model/i_icon_model_service.dart';

class IconModelService implements IIconModelService {

  final IDatabaseProvider databaseProvider;

  IconModelService({
    required this.databaseProvider,
  });

  @override
  Future<bool> save(IconModel iconModel) async {
    try {
      await databaseProvider.getDAO<IconDAO>().save(iconModel);
      return true;
    } catch (e) {
      return false;
    }
  }
}