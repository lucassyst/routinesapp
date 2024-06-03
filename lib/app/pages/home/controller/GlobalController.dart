import 'package:get/get.dart';

class GlobalController extends GetxController {
  String feature1 = 'feature1';
  String feature2 = 'feature2';
  String feature3 = 'feature3';
  String feature4 = 'feature4';

  var isShow = 0.obs;

  @override
  void onInit() {
    // isShow++;
    super.onInit();
  }
}