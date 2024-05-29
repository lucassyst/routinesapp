import 'package:routines_app/app/domain/entities/IconModel.dart';

abstract class IIconModelService {

  Future<bool> save(IconModel iconModel);

}