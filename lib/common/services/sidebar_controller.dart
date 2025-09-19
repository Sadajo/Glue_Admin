import 'package:get/get.dart';
import 'package:glue_admin/route/route.dart';

class SidebarController extends GetxService {
  static SidebarController get to => Get.find();
  RxString selectedGroup = ''.obs;
  RxString selectedSubMenu = '대시보드'.obs;
  RxBool isManager = false.obs;

  logout() {
    Get.offAllNamed(RoutName.login);
  }
}
