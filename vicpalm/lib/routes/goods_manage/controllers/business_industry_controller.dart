import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

/// 商品管理商品item控制器
class BusinessIndustryController extends GetxController with UserService {
  /// 初始化控制器
  BusinessIndustryController();

  ///
  final dataList = <String>[].obs;

  /// 第一级行业索引
  final mainLevel = 0.obs;

  /// 第二级行业索引
  final secondLevel = RxInt(-1);

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    getBusinessIndustry();
  }

  /// 获取经营行业数据
  Future<void> getBusinessIndustry() async {
    getTag("merchant");
  }
}
