import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';

/// 控制器
class TemporaryCardDetailsController extends GetxController {
  /// 初始化
  TemporaryCardDetailsController();

  /// 路由参数
  final info = (Get.arguments as Map<String, dynamic>).obs;

  /// 详情数据
  final _detailsInfo = GetTemporaryClerkResponseDataList().obs;

  /// 获取详情数据
  GetTemporaryClerkResponseDataList get detailsInfo => _detailsInfo.value;

  /// 设置详情数据
  set detailsInfo(GetTemporaryClerkResponseDataList value) {
    _detailsInfo(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    if (info.isNotEmpty) {
      if (info["item"] != null) {
        _detailsInfo(info["item"] as GetTemporaryClerkResponseDataList);
      }
    }
  }
}
