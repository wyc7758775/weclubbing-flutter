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

  List<GetImGroupsListEntityData> colorKeys = [];

  ///
  final _groupList = <GetImGroupsListEntityData>[].obs;

  String hh = 'nihao';

  int ii = 11;

  String qq = '33';

  final str = 0.obs;

  final list = <GetImGroupsListEntityData>[].obs;

  List<GetImGroupsListEntityData> arr = [];

  ///
  // Future<List<GetImGroupsListEntityData>> requestImGroupsListArr() async {
  //   try {
  //     final result = await getCustomerImGroupsList();
  //
  //     list(result);
  //
  //     return result;
  //   } catch (error, stackTrace) {
  //     Logger().debug(
  //       '验证',
  //       error: error,
  //       stackTrace: stackTrace,
  //     );
  //   }
  //
  //   return <GetImGroupsListEntityData>[];
  // }

  /// 分页加载消息
  Future<DSListRequestNetworkResult<GetImGroupsListEntityData>> requestMessages(
      int _pageIndex) async {
    // if (_pageIndex == 1) {
    //   _startMessage = null;
    // }

    // final result = await getCustomerImGroupsList();
    print('reques11111');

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

  ///
  Function square2 = () {
    return 1;
  };
}
