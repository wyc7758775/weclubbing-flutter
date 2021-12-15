import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class MemberCardListController extends GetxController
    with MemberCardListService {
  /// 构造
  MemberCardListController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 搜索框控制器
  final searchTextController = TextEditingController();

  /// 搜索框控制器
  final listController = DSListController<MemberCardListItem>();

  /// 搜索
  Future<void> search(String text) async {
    listController.refresh();
  }

  /// 获取会员卡列表
  Future<DSListRequestNetworkResult<MemberCardListItem>> getMemberCardList(
      int index) async {
    final _userCode = _userController.userInfo.code;
    if (_userCode == null || _userCode.isEmpty) {
      return DSListRequestNetworkResult<MemberCardListItem>(
        success: true,
        noMore: true,
      );
    }
    final _result = await getMemberCardListService(
      userCode: _userCode,
      index: index,
      filter: searchTextController.text,
    );
    final _list = _result?.data?.xList ?? [];
    return DSListRequestNetworkResult<MemberCardListItem>(
      success: true,
      data: _list,
      noMore: _list.isEmpty,
    );
  }
}
