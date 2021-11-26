import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';

/// 绑定
class HomeSearchBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<HomeSearchController>(() {
      return HomeSearchController();
    });
    Get.lazyPut<CompanyController>(() {
      return CompanyController();
    });
    Get.lazyPut<UserCollectionController>(() {
      return UserCollectionController();
    });
  }
}
