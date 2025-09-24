import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  final RxInt carsoulCurrentIndex = 0.obs;

  void updateCarsoulIndex(index) {
    carsoulCurrentIndex.value = index;
  }
}
