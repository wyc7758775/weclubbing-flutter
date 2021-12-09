import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/quick_map_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/settle_merchant_info_audit_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';

///未审核
const auditStatusNot = 0;

///审核不通过
const auditStatusFail = -1;

///审核通过
const auditStatusPass = 1;

///审核中
const auditStatusProgress = 2;

/// 入驻控制器
class InfoModifyController extends GetxController with SettleInService {
  ///
  InfoModifyController();
  final _userController = Get.find<UserController>();

  ///
  final _auditInfo = SettleMerchantInfoAuditEntity().obs;

  /// get
  SettleMerchantInfoAuditEntity get auditInfo => _auditInfo.value;

  ///头像
  final headImg = "".obs;

  ///
  final merchantName = "".obs;

  ///
  final merchantShortName = "".obs;

  ///企业分类
  final tagList = <String>[].obs;

  ///
  final tagName = "".obs;

  ///企业介绍
  final intro = "".obs;

  ///负责人姓名
  final inChargeController = TextEditingController();

  ///负责人电话
  final inChargePhoneController = TextEditingController();

  ///电话控制器
  final phoneController = TextEditingController();

  ///地址控制器
  final _quickMapAddressController = Get.put(QuickMapAddressController());

  ///企业宣传图
  final albumBg = <String>[].obs;

  ///营业执照备案
  final identificationImg = <String>[].obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getMerchantInfoAudit();
  }

  ///获取编辑信息
  void getMerchantInfoAudit() async {
    final result = await getInfoAuditEvent();
    if (result.code != null) {
      _auditInfo(result);
      initData();
    }
  }

  ///初始化数据
  void initData() {
    if (auditInfo.code != null) {
      albumBg(auditInfo.albumBg);
      merchantName(auditInfo.name);
      merchantShortName(auditInfo.shortName);
      final tag = auditInfo.tagCode ?? "";
      final listTag = <String>[];
      listTag.add(tag);
      tagList(listTag);
      tagName(auditInfo.tagName);
      intro(auditInfo.intro);
      phoneController.text = auditInfo.phone ?? "";
      inChargeController.text = auditInfo.incharge ?? "";
    }
  }

  ///获取失败理由
  String getFailDetail(String type) {
    String str = "";
    String reason = "";

    switch (type) {
      case "headImg":
        reason = auditInfo.headimgReason ?? "";
        str = "原因：" + reason;
        break;
      case "name":
        //只有名字不过
        if (auditInfo.nameAudit == auditStatusFail &&
            auditInfo.shortNameAudit != auditStatusFail) {
          reason = auditInfo.nameReason ?? "";
          str = "名称：" + reason;
        } else if (auditInfo.shortNameAudit == auditStatusFail &&
            auditInfo.nameAudit != auditStatusFail) {
          reason = auditInfo.shortNameReason ?? "";
          str = "短名称：" + reason;
        } else if (auditInfo.shortNameAudit == auditStatusFail &&
            auditInfo.nameAudit == auditStatusFail) {
          final reason1 = auditInfo.nameReason ?? "";
          final reason2 = auditInfo.shortNameReason ?? "";
          reason = "名称：" + reason1 + ",短名称：" + reason2;
          str = reason;
        }

        break;
      case "tagCode":
        reason = auditInfo.tagCodeReason ?? "";
        str = "原因：" + reason;
        break;
      case "phone":
        reason = auditInfo.phoneReason ?? "";
        str = "原因：" + reason;
        break;
      case "address":
        reason = auditInfo.addrReason ?? "";
        str = "原因：" + reason;
        break;
      case "inCharge":
        reason = auditInfo.inchargeReason ?? "";
        str = "原因：" + reason;
        break;
      case "inChargePhone":
        reason = auditInfo.inchargePhoneReason ?? "";
        str = "原因：" + reason;
        break;
      case "albumBg":
        reason = auditInfo.albumBgReason ?? "";
        str = "原因：" + reason;
        break;
      case "docs":
        reason = auditInfo.docsReason ?? "";
        str = "原因：" + reason;
        break;
      case "nature":
        reason = auditInfo.natureReason ?? "";
        str = "原因：" + reason;
        break;
      case "intro":
        reason = auditInfo.introReason ?? "";
        str = "原因：" + reason;
        break;
      default:
        break;
    }

    return str;
  }
}
