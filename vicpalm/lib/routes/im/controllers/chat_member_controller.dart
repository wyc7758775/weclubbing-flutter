import 'package:azlistview/azlistview.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_clerk_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_setting.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/member_list/chat_add_member_list.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:lpinyin/lpinyin.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

/// 控制器
class IMChatMemberController extends GetxController with IMService {
  /// 初始化
  IMChatMemberController();

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  final ItemScrollController itemScrollController = ItemScrollController();

  /// 添加群成员的列表
  // final groupsClerks = <GetImMemberClerkInfoEntityDataList>[].obs;

  final originList = <Languages>[].obs;
  final dataList = <Languages>[].obs;

  final selectCount = 0.obs;

  /// 初始化
  Future<void> init() async {
    final _memberProps = Get.arguments as IMChatAddMemberProps;

    getMultipleGroupsClerks(
        1,
        10000,
        _memberProps.groupId,
        _memberProps.code.toString(),
        _userController.userInfo.id.toString(),
        'current');
  }

  /// 初始化
  @override
  void onInit() {
    init();
    super.onInit();
  }

  /// 企业名片关联列表（添加群成员）
  Future<List<GetImMemberClerkInfoEntityDataList>> getMultipleGroupsClerks(
    int index,
    int limit,
    String groupId,
    String merchantCode,
    String userId,
    String condition,
  ) async {
    try {
      /// _userController.userInfo.id.toString临时，后面改
      final _result = await getMultipleGroupsClerkData(
          index, limit, groupId, merchantCode, userId, condition);
      if (_result != null) {
        // groupsClerks(_result.xList ?? []);
        loadGroupsClerkData(_result.xList ?? []);
        return _result.xList ?? [];
      }
      // return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getMultipleGroupsClerkData',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return <GetImMemberClerkInfoEntityDataList>[];
  }

  void loadGroupsClerkData(
      List<GetImMemberClerkInfoEntityDataList> groupsClerks) async {
    originList.assignAll(groupsClerks.map((v) {
      Languages model = Languages.fromJson(v.toJson());
      final String tag = PinyinHelper.getFirstWordPinyin(model.name)
          .substring(0, 1)
          .toUpperCase();
      model.id = v.id;
      model.headimg = v.headimg;
      model.merchantCode = v.merchantCode;
      model.userId = v.userId;
      print(tag);
      if (RegExp("[A-Z]").hasMatch(tag)) {
        model.tagIndex = tag;
      } else {
        model.tagIndex = "#";
      }
      return model;
    }).toList());

    _handleList(originList);
  }

  void _handleList(List<Languages> list) {
    dataList.clear();
    if (ObjectUtil.isEmpty(list)) {
      return;
    }
    dataList.addAll(list);

    // A-Z sort.
    SuspensionUtil.sortListBySuspensionTag(dataList);

    // show sus tag.
    SuspensionUtil.setShowSuspensionStatus(dataList);

    // setState(() {});

    if (itemScrollController.isAttached) {
      itemScrollController.jumpTo(index: 0);
    }
  }
}
