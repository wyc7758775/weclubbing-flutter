import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

/// 控制器
class IMChatGrouosListController extends GetxController with IMService {
  /// 初始化
  IMChatGrouosListController();

  ///
  final _groupList = <GetImGroupsListEntityData>[].obs;

  final str = 3.obs;

  final list = <GetImGroupsListEntityData>[].obs;

  final members_20 = <EMUserInfo>[].obs;

  final members = <EMUserInfo>[].obs;

  /// 初始化
  // Future<void> init() async {
  //   getGroupMembers_20();
  // }

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    // init();
  }

  /// 获取
  Future<List<EMUserInfo>> getGroupMembers_20(String groupId) async {
    try {
      final result = await requestGroupMembers(groupId, pageSize: 20);
      members_20(result.list ?? []);
      return result.list ?? [];
    } catch (error, stackTrace) {
      Logger().debug(
        'getGroupMembers_20',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return <EMUserInfo>[];
  }

  /// 获取
  Future<List<EMUserInfo>> getAllGroupMembers(String groupId) async {
    try {
      final result = await requestGroupMembers(groupId, pageSize: 3000);
      members(result.list ?? []);
      return result.list ?? [];
    } catch (error, stackTrace) {
      Logger().debug(
        'getAllGroupMembers',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return <EMUserInfo>[];
  }

  ///
  Future<DSListRequestNetworkResult<GetImGroupsListEntityData>> requestMessages(
      int _pageIndex) async {
    // final result = await getCustomerImGroupsList();

    final _list = await getCustomerImGroupsList();
    final _arr = <GetImGroupsListEntityData>[];
    for (final e in _list) {
      _arr.add(e);
    }
    return DSListRequestNetworkResult<GetImGroupsListEntityData>(
      data: _arr.toList(),
      noMore: true,
    );
  }
}
