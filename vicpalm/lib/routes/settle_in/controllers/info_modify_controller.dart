import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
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

  ///企业类型选择

  final chooseType = "".obs;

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

  ///承诺书
  final commitment = false.obs;

  ///是否有改动
  final _changeSubmit = true.obs;

  ///
  bool get changeSubmit => _changeSubmit.value;

  ///企业类型修改
  final changeMerchantType = "".obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  ///获取编辑信息
  void getMerchantInfoAudit() async {
    final result = await getInfoAuditEvent();
    if (result.code != null) {
      _auditInfo(result);
    }
  }

  ///初始化数据
  void initData() {
    final merchantInfo = _userController.merchantInfo;
    if (merchantInfo.code != null) {
      albumBg(merchantInfo.albumBg);
      merchantName(merchantInfo.name);
      merchantShortName(merchantInfo.shortName);
      final tag = merchantInfo.tagCode ?? "";
      final listTag = <String>[];
      listTag.add(tag);
      tagList(listTag);
      tagName(merchantInfo.tagName);
      intro(merchantInfo.intro);
      phoneController.text = merchantInfo.phone ?? "";
      inChargeController.text = merchantInfo.incharge ?? "";
      inChargePhoneController.text = merchantInfo.inchargePhone ?? "";

      _quickMapAddressController.address = merchantInfo.addr ?? "";
      _quickMapAddressController.lng = merchantInfo.lng ?? 0;
      _quickMapAddressController.lat = merchantInfo.lat ?? 0;
      if (merchantInfo.merchantType == SettleTypeKeys.merchant) {
        chooseType(merchantInfo.merchantType);
      }
    }
  }

  ///获取失败理由
  String getFailDetail(String type) {
    String str = "";
    String reason = "";
    final merchantInfo = _userController.merchantInfo;
    switch (type) {
      case "headImg":
        reason = merchantInfo.headimgReason ?? "";
        str = "原因：" + reason;
        break;
      case "name":
        //只有名字不过
        if (merchantInfo.nameAudit == auditStatusFail &&
            merchantInfo.shortNameAudit != auditStatusFail) {
          reason = merchantInfo.nameReason ?? "";
          str = "名称：" + reason;
        } else if (merchantInfo.shortNameAudit == auditStatusFail &&
            merchantInfo.nameAudit != auditStatusFail) {
          reason = merchantInfo.shortNameReason ?? "";
          str = "短名称：" + reason;
        } else if (merchantInfo.shortNameAudit == auditStatusFail &&
            merchantInfo.nameAudit == auditStatusFail) {
          final reason1 = merchantInfo.nameReason ?? "";
          final reason2 = merchantInfo.shortNameReason ?? "";
          reason = "名称：" + reason1 + ",短名称：" + reason2;
          str = reason;
        }

        break;
      case "tagCode":
        if (merchantInfo.tagCodeAudit == auditStatusFail) {
          reason = merchantInfo.tagCodeReason ?? "";
          str = "原因：" + reason;
        }

        break;
      case "phone":
        if (merchantInfo.phoneAudit == auditStatusFail) {
          reason = merchantInfo.phoneReason ?? "";
          str = "原因：" + reason;
        }
        break;
      case "address":
        if (merchantInfo.addrAudit == auditStatusFail) {
          reason = merchantInfo.addrReason ?? "";
          str = "原因：" + reason;
        }

        break;
      case "inCharge":
        if (merchantInfo.inchargeAudit == auditStatusFail) {
          reason = merchantInfo.inchargeReason ?? "";
          str = "原因：" + reason;
        }

        break;
      case "inChargePhone":
        if (merchantInfo.inchargePhoneAudit == auditStatusFail) {
          reason = merchantInfo.inchargePhoneReason ?? "";
          str = "原因：" + reason;
        }

        break;
      case "albumBg":
        if (merchantInfo.albumBgAudit == auditStatusFail) {
          reason = merchantInfo.albumBgReason ?? "";
          str = "原因：" + reason;
        }

        break;
      case "docs":
        if (merchantInfo.docsAudit == auditStatusFail) {
          reason = merchantInfo.docsReason ?? "";
          str = "原因：" + reason;
        }

        break;
      case "nature":
        if (merchantInfo.natureAudit == auditStatusFail) {
          reason = merchantInfo.natureReason ?? "";
          str = "原因：" + reason;
        }

        break;
      case "intro":
        if (merchantInfo.introAudit == auditStatusFail) {
          reason = merchantInfo.introReason ?? "";
          str = "原因：" + reason;
        }

        break;
      default:
        break;
    }

    return str;
  }

  ///判断merchant是否需要身份证, 返回0需要身份证
  bool isMerchantNatureFunc() {
    if (_userController.merchantInfo.merchantType == SettleTypeKeys.merchant &&
        _userController.merchantInfo.nature == 0) {
      return false;
    }
    return true;
  }
}
