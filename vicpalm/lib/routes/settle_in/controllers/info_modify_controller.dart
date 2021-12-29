import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/quick_map_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/settle_merchant_info_audit_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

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

  ///
  final nature = 1.obs;

  ///修改原因
  final reason = "".obs;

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
  final _albumBg = <String>[].obs;

  ///
  List<String> get albumBg => _albumBg;

  ///
  set albumBg(List<String> list) {
    _albumBg.clear();
    _albumBg.addAll(list);
  }

  ///营业执照备案
  final _identificationImg = <String>[].obs;

  ///
  List<String> get identificationImg => _identificationImg;

  ///
  set identificationImg(List<String> list) {
    _identificationImg.clear();
    _identificationImg.addAll(list);
  }

  ///承诺书
  final commitment = false.obs;

  ///是否有改动
  final _changeSubmit = false.obs;

  ///
  bool get changeSubmit => _changeSubmit.value;

  ///企业类型修改
  final changeMerchantType = "".obs;

  ///记录修改的字段
  final changeItems = "".obs;

  ///提示哪些没改
  final noticeNoDeal = "".obs;

  ///提交参数
  final paramsSubmit = <String, dynamic>{}.obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();

    ///监听变化
    addInfoListener();
  }

  ///获取编辑信息
  void getMerchantInfoAudit() async {
    final result = await getInfoAuditEvent();
    if (result.code != null) {
      _auditInfo(result);
    }
  }

  /// 监听每个变量变化，然后
  void addInfoListener() {
    ever<int>(nature, (value) {
      checkIsEdit();
    });
    ever<String>(chooseType, (value) {
      checkIsEdit();
    });

    ever<String>(headImg, (value) {
      checkIsEdit();
    });
    ever<String>(merchantName, (value) {
      checkIsEdit();
    });

    ever<String>(merchantShortName, (value) {
      checkIsEdit();
    });
    ever<List<String>>(tagList, (value) {
      checkIsEdit();
    });

    ever<String>(tagName, (value) {
      checkIsEdit();
    });
    ever<String>(intro, (value) {
      checkIsEdit();
    });
    ever<List<String>>(_albumBg, (value) {
      checkIsEdit();
    });
    ever<List<String>>(_identificationImg, (value) {
      checkIsEdit();
    });

    inChargeController.addListener(() {
      checkIsEdit();
    });
    inChargePhoneController.addListener(() {
      checkIsEdit();
    });
    phoneController.addListener(() {
      checkIsEdit();
    });

    ever<String>(_quickMapAddressController.addressObs, (value) {
      checkIsEdit();
    });
    ever<double>(_quickMapAddressController.latObs, (value) {
      checkIsEdit();
    });
    ever<double>(_quickMapAddressController.lngObs, (value) {
      checkIsEdit();
    });
  }

  ///初始化数据
  void initData() {
    final merchantInfo = _userController.merchantInfo;
    if (merchantInfo.code != null) {
      nature(merchantInfo.nature);
      _albumBg(merchantInfo.albumBg);
      _identificationImg(merchantInfo.docs);
      merchantName(merchantInfo.name);
      merchantShortName(merchantInfo.shortName);
      headImg(merchantInfo.headimg);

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

  ///
  void packParams() async {
    final params = <String, dynamic>{};
    if (headImg.value == "") {
      DSToast.show(text: "请上传头像");
      return;
    }

    if (merchantName.value == "") {
      DSToast.show(text: "请填写名称");
      return;
    }

    if (tagList.isEmpty) {
      DSToast.show(text: "请选择行业");
      return;
    }

    if (phoneController.text == "") {
      DSToast.show(text: "请填写联系电话");
      return;
    } else if (!checkPhone(phoneController.text)) {
      return;
    }

    if (intro.value == "") {
      DSToast.show(text: "请填写企业简介");
      return;
    }

    if (_quickMapAddressController.address == "") {
      DSToast.show(text: "请填写地址");
      return;
    } else if (_quickMapAddressController.lat == 0 &&
        _quickMapAddressController.lng == 0) {
      DSToast.show(text: "请定位地址");
      return;
    }

    if (inChargeController.text == "") {
      DSToast.show(text: "请填写负责人姓名");
      return;
    }

    if (inChargePhoneController.text == "") {
      DSToast.show(text: "请填写负责人电话");
      return;
    } else if (!checkPhone(inChargePhoneController.text)) {
      DSToast.show(text: "负责人姓名格式错误");
      return;
    }

    if (albumBg.isEmpty) {
      DSToast.show(text: "请上传宣传图");
      return;
    }

    if (identificationImg.isEmpty) {
      if (_userController.merchantInfo.merchantType ==
          SettleTypeKeys.official) {
        DSToast.show(text: "请上传邀请函");
      } else if (nature.value == 0) {
        if (identificationImg[0] == "") {
          DSToast.show(text: "请上传身份证正面照");
        } else if (identificationImg[1] != "") {
          DSToast.show(text: "请上传身份证反面照");
        }
      } else {
        DSToast.show(text: "请上传营业执照");
      }

      return;
    }

    if (nature.value == 0 && commitment.value == false) {
      DSToast.show(text: "");
      return;
    }

    ///修改reason

    if (noticeNoDeal.value != "") {
      DSDialog.show(
          titleText: "提示",
          messageText: noticeNoDeal + "审核不通过，你还未对这些问题项进行修改，确认是否提交",
          onConfirm: () async {
            /// 直接调起支付
            final result = await merchantEditData(paramsSubmit);
            if (result) {
              DSToast.show(text: "信息修改提交成功");
              _userController.refresh();
              Get.until((route) {
                return Get.currentRoute == HomePageKeys.home;
              });
            }
          });
    } else {
      final result = await merchantEditData(paramsSubmit);
      if (result) {
        DSToast.show(text: "信息修改提交成功");
        _userController.refresh();
        Get.until((route) {
          return Get.currentRoute == HomePageKeys.home;
        });
      }
    }
  }

  ///判断是否修改了
  void checkIsEdit() {
    String changeItem = "";
    bool change = false;
    String failNoDeal = "";
    final params = <String, dynamic>{};
    final merchantInfo = _userController.merchantInfo;

    if (isDifferent(headImg.value, merchantInfo.headimg ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",headimg" : "headimg";
      params["headimg"] = headImg.value;
    }

    if (nature.value != merchantInfo.nature) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",nature" : "nature";
      params["nature"] = nature.value;
      params["reason"] = reason.value;
    } else if (merchantInfo.natureAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",入驻类型" : "入驻类型";
    }

    if (isDifferent(merchantName.value, merchantInfo.name ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",name" : "name";
      params["name"] = merchantName.value;
    } else if (merchantInfo.nameAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",名称" : "名称";
    }
    if (isDifferent(merchantShortName.value, merchantInfo.shortName ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",shortName" : "shortName";
      params["shortName"] = merchantShortName.value;
    } else if (merchantInfo.shortNameAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",短名称" : "短名称";
    }
    final tag = merchantInfo.tagCode ?? "";
    final listTag = <String>[];
    listTag.add(tag);
    if (isDifferentArray(tagList, listTag) ||
        isDifferent(tagName.value, merchantInfo.tagName ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",tagCode" : "tagCode";
      params["tagCode"] = tagList;
    } else if (merchantInfo.tagCodeAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",行业" : "行业";
    }

    if (isDifferent(phoneController.text, merchantInfo.phone ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",phone" : "phone";
      params["phone"] = phoneController.text;
    } else if (merchantInfo.phoneAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",联系电话" : "联系电话";
    }

    if (isDifferent(intro.value, merchantInfo.intro ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",intro" : "intro";
      params["intro"] = intro.value;
    } else if (merchantInfo.introAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",简介" : "简介";
    }

    if (isDifferent(inChargeController.text, merchantInfo.incharge ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",incharge" : "incharge";
      params["incharge"] = inChargeController.text;
    } else if (merchantInfo.inchargeAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",负责人姓名" : "负责人姓名";
    }

    if (isDifferent(
        inChargePhoneController.text, merchantInfo.inchargePhone ?? "")) {
      change = true;
      changeItem =
          changeItem != "" ? changeItem + ",inchargePhone" : "inchargePhone";
      params["inchargePhone"] = inChargePhoneController.text;
    } else if (merchantInfo.inchargePhoneAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",负责人电话" : "负责人电话";
    }
    if (isDifferent(
        _quickMapAddressController.address, merchantInfo.addr ?? "")) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",location" : "location";

      params["addr"] = _quickMapAddressController.address;
      params["lng"] = _quickMapAddressController.lng;
      params["lat"] = _quickMapAddressController.lat;
    } else if (merchantInfo.addrAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",企业地址" : "企业地址";
    }

    if (isDifferentArray(albumBg, merchantInfo.albumBg ?? [])) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",albumBg" : "albumBg";
      params["albumBg"] = const JsonEncoder().convert(albumBg);
    } else if (merchantInfo.albumBgAudit == auditStatusFail) {
      failNoDeal = failNoDeal != "" ? failNoDeal + ",宣传图" : "宣传图";
    }

    if (isDifferentArray(identificationImg, merchantInfo.docs ?? [])) {
      change = true;
      changeItem = changeItem != "" ? changeItem + ",docs" : "docs";
      params["docs"] = const JsonEncoder().convert(identificationImg);
    } else if (merchantInfo.docsAudit == auditStatusFail) {
      String name = "营业执照备案";
      if (merchantInfo.merchantType == SettleTypeKeys.official) {
        name = "邀请函";
      } else if (nature.value == 0) {
        name = "个人身份证";
      }
      failNoDeal = failNoDeal != "" ? failNoDeal + "," + name : name;
    }

    noticeNoDeal(failNoDeal);
    changeItems(changeItem);
    _changeSubmit(change);
    params["items"] = changeItems.value;
    params["item"] = changeItems.value;
    paramsSubmit(params);
  }

  ///两个字段或者数组是否一致
  bool isDifferent(String text1, String text2) {
    if (text1 != "" && text2 != "") {
      return text1.compareTo(text2) != 0;
    } else if (text1 == "" && text2 != "") {
      return true;
    } else if (text2 == "" && text1 != "") {
      return true;
    }
    return false;
  }

  ///两个字段或者数组是否一致
  bool isDifferentArray(List<String> array1, List<String> array2) {
    final arr1 = array1;
    final arr2 = array2;

    if (arr1.isNotEmpty && arr2.isNotEmpty) {
      if (arr1.length != arr2.length) {
        return true;
      } else {
        for (int i = 0; i < arr1.length; i++) {
          final item1 = arr1[i];
          final item2 = arr2[i];
          if (item1 != item2) {
            return true;
          }
        }
      }
    } else if (arr1.isNotEmpty && arr2.isEmpty) {
      return true;
    } else if (arr1.isEmpty && arr2.isNotEmpty) {
      return true;
    }
    return false;
  }

  /// 填写手机是否正确
  bool checkPhone(String input) {
    if (input.isEmpty) {
      DSToast.show(text: '手机号码为空');
      return false;
    } else if (input.length != 11) {
      DSToast.show(text: '手机号码错误');
      return false;
    } else if (!RegExp(r"1[0-9]\d{9}$").hasMatch(input)) {
      DSToast.show(text: '手机号码错误');
      return false;
    }
    return true;
  }
}
