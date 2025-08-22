import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:zamzami/classes/crud.dart';
import 'package:zamzami/contrallers/homepage_contraller.dart';
import 'package:zamzami/contrallers/network_contraller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
  
    Get.put(Crud());
    Get.put(HomePageContraller());
        Get.put(NetworkContraller(), permanent: true);

   }

}
