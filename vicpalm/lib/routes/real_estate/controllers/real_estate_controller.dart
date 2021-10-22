import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_folds.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/services/relai_estate_servoces.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 控制器
class RealEstateController extends GetxController with RealEstateServices {
  /// 初始化
  RealEstateController();

  final _userController = UserController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // getFolderAppDir(
    //     merchantCode: _userController.userInfo.merchantCode!,
    //     limit: 3,
    //     index: 1);
    getProjectInfo(eventCode: '1635927163434105317');
  }

  /// 企业房产项目列表
  /// wzj 2021/10/20 10:23
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [EstateList] - 如果为null则返回空的实体
  ///
  void getEstates(
      {required String storeCode, RxList<EstateListList>? callBack}) async {
    getEstateList(storeCode: storeCode).then((value) {
      if (callBack != null) {
        callBack.addAll(value.xList ?? []);
      }
    });
  }

  /// 获取楼市资料
  Future<List<EstateFolds>> getProjectDocument(
      {required String merchantCode}) async {
    return await getFolderAppDir(merchantCode: merchantCode);
  }
}
