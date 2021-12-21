import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 成为推广人控制器
class ApplyPromoteController extends GetxController with PromoteService {
  /// 构造
  ApplyPromoteController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 基础信息
  final basisInfo = List.generate(2, (index) => TextEditingController());

  /// 处理提交
  void handleSubmit() {
    if (basisInfo[0].text.isEmpty) {
      DSToast.show(text: "请填写姓名");
      return;
    }

    if (basisInfo[1].text.isEmpty) {
      DSToast.show(text: "请填写邀请码");
      return;
    }

    createPromoter(ownerCode: basisInfo[1].text).then((value) {});
  }
}
