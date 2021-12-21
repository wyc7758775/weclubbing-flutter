import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_goods_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/live_start_video_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 视频列表控制器
class LiveStartShortVideoListController extends GetxController
    with LiveStartVideoListService {
  /// 构造
  LiveStartShortVideoListController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 短视频控制器
  final _shortVideoController = Get.find<LiveStartShortVideoController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 草稿//////////////////////////////////////////////////////////////////////

  /// 短视频草稿列表是否可选择
  bool get isDraftListSelectable => _isDraftListSelectable.value;
  final _isDraftListSelectable = false.obs;

  /// 设置短视频草稿列表是否可选择
  set isDraftListSelectable(bool value) {
    _isDraftListSelectable(value);
  }

  /// 短视频草稿列表-id选择列表
  List<String> get draftListSelectableList => _draftListSelectableList;
  final _draftListSelectableList = <String>[].obs;

  /// 设置短视频草稿列表是否可选择
  void toggleDraftListSelectableListItem(String id) {
    if (draftListSelectableList.contains(id)) {
      _draftListSelectableList.remove(id);
      _draftListSelectableList.refresh();
    } else {
      _draftListSelectableList.add(id);
    }
  }

  /// 设置短视频草稿列表是否可选择
  void selectDraftListSelectableListItems(List<String> ids) {
    _draftListSelectableList.assignAll(ids);
  }

  /// 重置短视频草稿列表页面
  void clearShortVideoDraftPage() {
    isDraftListSelectable = false;
    _draftListSelectableList.assignAll([]);
  }

  /// 删除草稿
  Future<bool> removeDraft() async {
    if (draftListSelectableList.isNotEmpty) {
      final _cancelToast = DSToast.show(type: DSToastType.loading);
      final ids = draftListSelectableList.join(',');
      final _result = await removeShortVideoDraftService(ids: ids);
      await _cancelToast();
      String _message = '删除草稿成功';
      if (_result == null || !_result.success) {
        _message = _result?.message ?? '删除草稿失败';
      }
      DSToast.show(text: _message);
      _draftListSelectableList.assignAll([]);
      _shortVideoController.getShortVideoDraftInfo(forceRefresh: true);
      return _result?.success ?? false;
    }
    return false;
  }

  /// 短视频列表/////////////////////////////////////////////////////////////////

  final shortVideoListControllerOfStartPage =
      DSListController<LiveGetShortVideoListItem>();

  /// 刷新短视频列表
  Future<void> refreshShortVideoListOfStartPage() async {
    shortVideoListControllerOfStartPage.refresh();
  }

  /// 获取短视频列表
  Future<DSListRequestNetworkResult<LiveGetShortVideoListItem>>
      getShortVideoList(
    int index, {
    bool isDraft = false,
  }) async {
    if (_userController.merchantCodeValid) {
      if (index == 1) {
        _shortVideoController.getShortVideoDraftInfo(forceRefresh: true);
      }
      final _result = await getShortVideoListService(
        merchantCode: _userController.merchantCode!,
        isDraft: isDraft ? 1 : 0,
        pageIndex: index,
      );
      final _list = _result?.xList ?? [];
      return DSListRequestNetworkResult<LiveGetShortVideoListItem>(
        success: true,
        data: _list,
        noMore: _list.isEmpty,
      );
    }
    return DSListRequestNetworkResult<LiveGetShortVideoListItem>(
      success: true,
      noMore: true,
    );
  }

  /// 商品//////////////////////////////////////////////////////////////////////

  /// 获取短视频商品列表
  Future<DSListRequestNetworkResult<LiveGetShortVideoGoodsListItem>>
      getShortVideoGoodsList(
    int index, {
    bool forceRefresh = false,
  }) async {
    if (_userController.merchantCodeValid) {
      final _result = await getShortVideoGoodsListService(
        pageIndex: index,
        storeCode: _userController.merchantCode!,
        forceRefresh: forceRefresh,
      );
      final _list = _result?.xList ?? [];
      return DSListRequestNetworkResult<LiveGetShortVideoGoodsListItem>(
        success: true,
        data: _list,
        noMore: _list.isEmpty,
      );
    }
    return DSListRequestNetworkResult<LiveGetShortVideoGoodsListItem>(
      success: true,
      noMore: true,
    );
  }
}
