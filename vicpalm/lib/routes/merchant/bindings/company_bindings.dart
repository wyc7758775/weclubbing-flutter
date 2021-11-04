import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/controllers/real_estate_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';

///
class CompanyBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<CompanyController>(() => CompanyController());
    Get.lazyPut<RealEstateController>(() => RealEstateController());
    Get.lazyPut<UserCollectionController>(() => UserCollectionController());
  }
}
