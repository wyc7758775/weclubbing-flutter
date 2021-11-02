import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/10/29 16:35
/// 说明: 代理团队控制器
class PromoterTeamController extends GetxController with PromoteService {
  /// 初始化
  PromoterTeamController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getUserTeamInfos();
    getUserTeamCounts();
  }

  /// 用户团队列表
  final _userTeamList = <GetUserTeamListResponseData>[].obs;

  /// 获取用户团队列表
  List<GetUserTeamListResponseData> get userTeamList => _userTeamList;

  /// 设置用户团队列表
  set userTeamList(List<GetUserTeamListResponseData> value) {
    _userTeamList(value);
  }

  /// 用户团队统计信息
  final _teamInfo = GetUserTeamInfoResponseData().obs;

  /// 获取用户团队统计信息
  GetUserTeamInfoResponseData get teamInfo => _teamInfo.value;

  /// 设置用户团队统计信息
  set teamInfo(GetUserTeamInfoResponseData value) {
    _teamInfo(value);
  }

  /// 用户的团队数量(个人代理,推广员)
  final _teamCount = 0.obs;

  /// 获取用户的团队数量(个人代理,推广员)
  int get teamCount => _teamCount.value;

  /// 设置用户的团队数量(个人代理,推广员)
  set teamCount(int value) {
    _teamCount(value);
  }

  /// 切换的下标
  final _currentIndex = 0.obs;

  /// 获取切换的下标
  int get currentIndex => _currentIndex.value;

  /// 设置切换的下标
  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 获取用户团队统计信息
  Future<void> getUserTeamInfos() async {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }

    getUserTeamInfo(userId: _userController.userId!).then((value) {
      if (value != null) {
        _teamInfo(value);
      }
    });
  }

  /// 获取用户的团队数量(个人代理,推广员)
  Future<void> getUserTeamCounts() async {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }
    getUserTeamCount(userId: _userController.userId!).then((value) {
      if (value != null) {
        _teamCount(value);
      }
    });
  }

  /// 获取过期企业管理列表
  Future<DSListRequestNetworkResult<GetUserTeamListResponseData>>
      getUserTeamLists(
    int page,
  ) async {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    final int skip = (page - 1) * 20;

    final result = await getUserTeamList(
      skip: skip,
      limit: 20,
      userId: _userController.userId!,
    );

    ///

    if (result != null) {
      if (page == 1) {
        userTeamList.clear();
      }

      userTeamList.addAll(result);

      return DSListRequestNetworkResult(
        noMore: result.isEmpty,
        data: userTeamList,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
