import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

/// 控制器
class IMChatGrouosListController extends GetxController with IMService {
  /// 初始化
  IMChatGrouosListController();

  ///
  final _groupList = <GetImGroupsListEntityData>[].obs;

  final str = 0.obs;

  final list = <GetImGroupsListEntityData>[].obs;

  /// 获取验证码
  Future<List<GetImGroupsListEntityData>> phoneAcAction() async {
    try {
      final result = await getCustomerAddressList();

      list(result);

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '验证',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return <GetImGroupsListEntityData>[];
  }

  /// 分页加载消息
  Future<DSListRequestNetworkResult<GetImGroupsListEntityData>> requestMessages(
      int _pageIndex) async {
    // if (_pageIndex == 1) {
    //   _startMessage = null;
    // }
    // final result = await getCustomerAddressList();
    return DSListRequestNetworkResult<GetImGroupsListEntityData>(
      data: list.toList(),
      noMore: list.isEmpty,
    );
  }
}
