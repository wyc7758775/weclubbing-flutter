import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/services/service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class EsignController extends GetxController with EsignService {
  /// 初始化
  EsignController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 列表控制器
  final listController = DSListController<List<AgreementListItem>>();

  ///获取用户id
  String? getUserId () {
    final _signController = Get.find<SignController>();
    final _userController = Get.find<UserController>();
    if (!_signController.isSignIn) {
      return null;
    }else {
      return _userController.userInfo.id;
    }
  }

  /// 获取签署链接
  Future<String?> getSignUrl(AgreementListItem protocolData) async {
    String? userId = getUserId();
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return null;
    }
    if (protocolData.templateId == null) {
      return null;
    }
    final _result = await getJudgeStatus(templateId:protocolData.templateId!, userId:userId, countyCode:protocolData.countyCode);
    if (_result != null) {
      return _result;
    }
    return null;
  }

  /// 获取视频广场列表
  Future<DSListRequestNetworkResult<List<AgreementListItem>>> getAgreementList(
      int index) async {
    final _arr = <List<AgreementListItem>>[];
    String? userId = getUserId();
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return DSListRequestNetworkResult<List<AgreementListItem>>(
        noMore: true,
        data: _arr,
      );
    }

    final _result =
        await getAgreementListService(userId: userId);
    final _data = _result.data;
    if (_data != null) {
      _arr.add(_data.signList ?? []);
      _arr.add(_data.regionAgentList ?? []);
      _arr.add(_data.promoteList ?? []);
      _arr.add(_data.checkinList ?? []);
    }
    return DSListRequestNetworkResult<List<AgreementListItem>>(
      noMore: true,
      data: _arr,
    );
  }
}
