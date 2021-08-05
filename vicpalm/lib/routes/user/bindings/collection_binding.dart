import 'package:com_weclubbing_vicpalm/routes/user/controllers/browse_records_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class CollectionBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<UserCollectionController>(() => UserCollectionController());
    Get.lazyPut<BrowseRecordsController>(() => BrowseRecordsController());
  }
}
