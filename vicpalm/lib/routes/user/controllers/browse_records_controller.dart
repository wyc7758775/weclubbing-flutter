import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class BrowseRecordsController extends GetxController {
  /// 构造
  BrowseRecordsController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// tab索引
  final _tabIndex = 0.obs;

  /// tab索引
  int get tabIndex => _tabIndex.value;

  /// tab索引
  set tabIndex(int value) {
    _tabIndex(value);
  }
}
