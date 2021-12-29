import 'dart:convert';

import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/check_in_clerk_365_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/check_in_request.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/quick_map_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_item.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 入驻控制器
class SettleInController extends GetxController with SettleInService {
  /// 初始化
  SettleInController();

  final _quickMapAddressController = Get.put(QuickMapAddressController());

  ///
  final _payController = Get.put(PayController());

  ///用户控制器
  final _userController = Get.find<UserController>();

  /// 数据列表
  final _data = <FeeItem>[].obs;

  ///资费详情
  final _feedPayInfo = FeePayInfoEntity().obs;

  /// get
  FeePayInfoEntity get feedPayInfo => _feedPayInfo.value;

  final _settleTitle = "企业入驻".obs;

  /// 入驻标题
  String get settleTitle => _settleTitle.value;

  /// get
  List<FeeItem> get data => _data;

  /// set
  set data(List<FeeItem> val) {
    _data.clear();
    _data(val);
  }

  ///
  final _touchItem = FeeItem().obs;

  /// get
  FeeItem get touchItem => _touchItem.value;

  /// set
  set touchItem(FeeItem val) {
    _touchItem(val);
    _touchItem.refresh();
  }

  ///
  final _chooseItem = FeeItem().obs;

  /// get
  FeeItem get chooseItem => _chooseItem.value;

  /// set
  set chooseItem(FeeItem val) {
    _chooseItem(val);
    _chooseItem.refresh();
  }

  //////////////////////////////
  ///姓名控制器
  final nickNameController = TextEditingController();

  ///电话控制器
  final phoneController = TextEditingController();

  ///微信控制器
  final wechatController = TextEditingController();

  ///公司名控制器
  final companyController = TextEditingController();

  ///职位名控制器
  final positionController = TextEditingController();

  ///推广员工号
  final promoterController = TextEditingController();

  ///推广员工号
  final ticketCodeController = TextEditingController();

  ///负责人姓名
  final inChargeController = TextEditingController();

  ///负责人电话
  final inChargePhoneController = TextEditingController();

  ///地图控制器
  AMapController? mapController;

  ///企业名称
  final merchantName = "".obs;

  ///企业短名称
  final merchantShortName = "".obs;

  ///企业分类
  final tagList = <String>[].obs;

  ///
  final tagName = "".obs;

  ///入驻烈性
  final _checkInType = "merchant".obs;

  ///
  String get checkInType => _checkInType.value;

  ///
  set checkInType(String type) {
    _checkInType.value = type;
  }

  ///推广人code
  final promoterCode = "".obs;

  ///优惠券
  final ticketCode = "".obs;

  ///
  final inCharge = "".obs;

  ///
  final inChargePhone = "".obs;

  ///增值服务
  final services = <FeePayInfoServices>[].obs;

  ///优惠券列表
  final _couponArray = <FeePayServicesEntity>[].obs;

  /// get
  List<FeePayServicesEntity> get couponArray => _couponArray;

  /// set
  set couponArray(List<FeePayServicesEntity> val) {
    _couponArray.clear();
    _couponArray.addAll(val);
  }

  ///增值服务
  final servicesSelected = <FeeItemDefaultSelect>[].obs;

  ///头像
  final headImg = "".obs;

  ///缴费方式
  final selectPayType = "stepOnlineOnce".obs;

  ///同意协议
  final agreement = false.obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  ///  初始化
  void init() async {
    data = await getFeeList();

    ///赋值第一个
    if (data.isNotEmpty) {
      chooseSettleIn(data[0]);
    }
  }

  ///选择哪一个
  void chooseSettleIn(FeeItem? item) {
    if (item != null) {
      _chooseItem(item);
      final defaultSelect = item.defaultSelect;

      ///赋值
      _checkInType(item.merchantType);

      ///初始化请求一次资费
      final array = <FeePayServicesEntity>[];
      if (defaultSelect != null) {
        servicesSelected.clear();
        servicesSelected.add(defaultSelect);
        final entity = FeePayServicesEntity();
        entity.ticketCode = defaultSelect.ticketCode;
        entity.code = defaultSelect.code;
        array.add(entity);
      }
      _couponArray(array);

      ///请求资费
      getFeeInfo(promoterCode.value, ticketCode.value, array);
    }
  }

  ///获取资费,把页面传值传进来
  void getFeeInfo(String? promoterCode, String? ticketCode,
      List<FeePayServicesEntity>? services) async {
    final merchantType = checkInType;
    final pCode = promoterCode ?? "";
    final tCode = ticketCode ?? "";
    final service = services ?? <FeePayServicesEntity>[];
    final result = await getFeePayInfo(merchantType, pCode, tCode, service);
    if (result.xList != null) {
      _feedPayInfo(result);
      setService(feedPayInfo.services);
    }
  }

  ///
  void setService(List<FeePayInfoServices>? services) {
    ///赋值servicesSelected
    final sers = services ?? <FeePayInfoServices>[];
    //final ndefault = <FeeItemDefaultSelect>[];
    final xList = feedPayInfo.xList ?? <FeePayInfoList>[];
    for (var i = 0; i < xList.length; i++) {
      for (var j = 0; j < sers.length; j++) {
        if (xList[i].code == sers[j].code) {
          sers[j].choose = true;
        }
      }
    }

    //servicesSelected(ndefault);

    ///把选中的赋值
    feedPayInfo.services = sers;
  }

  ///标题
  void setSettleTitle() {
    String title = "企业入驻";
    final type = checkInType;
    if (type == SettleTypeKeys.channel || type == SettleTypeKeys.channelPro) {
      title = "品牌入驻";
    } else if (type == SettleTypeKeys.official) {
      title = '公共事务入驻';
    } else if (type == SettleTypeKeys.ultimate) {
      title = '旗舰入驻';
    }
    _settleTitle(title);
  }

  ///普通企业
  bool submitCheck() {
    if (merchantName.value == "") {
      DSToast.show(text: '请填写名称');
      return false;
    }
    if (merchantName.value.length > 20) {
      DSToast.show(text: '企业名称长度超过20个字符');
      return false;
    }

    if (tagList.isEmpty) {
      DSToast.show(text: '请选择经营行业');
      return false;
    }
    if (phoneController.text == "") {
      DSToast.show(text: '请填写联系电话');
      return false;
    }

    if (!checkPhone(phoneController.text)) {
      DSToast.show(text: '联系电话格式错误');
      return false;
    }

    if (inChargeController.text == "") {
      DSToast.show(text: '请填写负责人姓名');
      return false;
    }
    if (inChargePhoneController.text == "") {
      DSToast.show(text: '请填写负责人电话');
      return false;
    }

    if (!checkPhone(inChargePhoneController.text)) {
      DSToast.show(text: '负责人电话格式错误');
      return false;
    }

    if (_quickMapAddressController.lat == 0 &&
        _quickMapAddressController.lng == 0) {
      DSToast.show(text: '请定位地址');
      return false;
    }

    if (_quickMapAddressController.address == "") {
      DSToast.show(text: '请填写详细地址');
      return false;
    }
    if (!agreement.value) {
      DSToast.show(text: '请阅读且同意入驻协议');
      return false;
    }
    return true;
  }

  ///365特殊校验
  bool submitCheck365() {
    if (headImg.value == "") {
      DSToast.show(text: '请上传头像');
      return false;
    }
    if (nickNameController.text == "") {
      DSToast.show(text: '请填写姓名');
      return false;
    }

    if (phoneController.text == "") {
      DSToast.show(text: '请填写电话');
      return false;
    }

    if (!checkPhone(phoneController.text)) {
      DSToast.show(text: '电话格式错误');
      return false;
    }

    if (companyController.text == "") {
      DSToast.show(text: '请填写公司名称');
      return false;
    }

    if (companyController.text.length > 20) {
      DSToast.show(text: '公司名称长度超过20个字');
      return false;
    }

    if (positionController.text == "") {
      DSToast.show(text: '请填写职位');
      return false;
    }

    if (tagList.isEmpty) {
      DSToast.show(text: '请选择经营行业');
      return false;
    }

    if (_quickMapAddressController.lat == 0 &&
        _quickMapAddressController.lng == 0) {
      DSToast.show(text: '请定位地址');
      return false;
    }

    if (_quickMapAddressController.address == "") {
      DSToast.show(text: '请填写详细地址');
      return false;
    }

    if (!agreement.value) {
      DSToast.show(text: '请阅读且同意入驻协议');
      return false;
    }

    return true;
  }

  ///提交
  void submit() {
    ///增值服务为空，就是没有购买的项目
    if (feedPayInfo.xList == null && feedPayInfo.xList!.isEmpty) {
      DSToast.show(text: '未获取到入驻费用，请重新选择');
      return;
    }

    final stepInfo = _userController.userInfo.stepInfo;
    if (stepInfo != null &&
        stepInfo.stepType != null &&
        stepInfo.stepType == SettleTypeKeys.stepOnlineOnce) {
      DSDialog.show(
          titleText: "提示",
          cancelText: null,
          messageText: "您有未完成的线上入驻支付订单",
          onConfirm: () {
            /// 直接调起支付
            Get.toNamed<dynamic>(SettlePageKeys.settleInStepInfo);
          });
      return;
    }

    if (_userController.userInfo.merchantCode != "") {
      DSDialog.show(
          titleText: "提示",
          cancelText: null,
          messageText: "您已经入驻，请到续费升级页面进行企业升级",
          onConfirm: () {
            /// 退出
            Get.until((route) {
              return Get.currentRoute == HomePageKeys.home;
            });
          });
      return;
    }

    final xList = feedPayInfo.xList ?? <FeePayInfoList>[];
    final array = <dynamic>[];
    for (int i = 0; i < xList.length; i++) {
      final item = xList[i];
      if (item.code != null) {
        ///排除年费
        if (!item.code!.contains(".year") &&
            !item.code!.contains(".quarter") &&
            !item.code!.contains(".mouth")) {
          final serv = <String, String>{};
          serv["code"] = item.code!;
          if (item.ticketCode != null) {
            serv["ticketCode"] = item.ticketCode!;
          }
          array.add(serv);
        }
      }
    }

    if (chooseItem.merchantType == SettleTypeKeys.personal365) {
      ///校验365
      if (!submitCheck365()) {
        return;
      }

      final params365 = CheckInClerk365Request(
        clerkHeadimg: headImg.value,
        headimg: headImg.value,
        clerkName: nickNameController.text,
        clerkPhone: phoneController.text,
        phone: phoneController.text,
        name: companyController.text,
        clerkPosition: positionController.text,
        clerkWx: wechatController.text,
        lat: _quickMapAddressController.lat,
        lng: _quickMapAddressController.lng,
        addr: _quickMapAddressController.address,
        tagList: const JsonEncoder().convert(tagList),
        services: const JsonEncoder().convert(array),
        ticketCode: ticketCode.value,
        promoterCode: promoterCode.value,
        merchantType: checkInType,
        checkInType: feedPayInfo.type,
        stepType: selectPayType.value,
        nature: 0,
      );
      if (promoterCode.value == "") {
        DSDialog.show(
            titleText: "提示",
            messageText: "您还未填写邀请码，您确定入驻？",
            onConfirm: () {
              /// 直接调起支付
              _payController.paySubmit(
                  model: params365,
                  type: BuyType.checkInClerk365,
                  callBack: (value) {
                    if (value) {
                      _userController.getUserInfo();
                      _userController.getMerchantInfo();
                      DSToast.show(text: '支付成功');

                      Get.toNamed<dynamic>(SettlePageKeys.settleInExample);
                    }
                  });
            });
      } else {
        /// 直接调起支付
        _payController.paySubmit(
            model: params365,
            type: BuyType.checkInClerk365,
            callBack: (value) {
              if (value) {
                _userController.getUserInfo();
                _userController.getMerchantInfo();
                DSToast.show(text: '支付成功');

                Get.toNamed<dynamic>(SettlePageKeys.settleInExample);
              }
            });
      }
    } else {
      ///校验普通企业
      if (!submitCheck()) {
        return;
      }
      final params = CheckInRequest(
        name: merchantName.value,
        services: const JsonEncoder().convert(array),
        tagList: const JsonEncoder().convert(tagList),
        phone: phoneController.text,
        incharge: inChargeController.text,
        inchargePhone: inChargePhoneController.text,
        lat: _quickMapAddressController.lat,
        lng: _quickMapAddressController.lng,
        addr: _quickMapAddressController.address,
        merchantType: checkInType,
        checkInType: feedPayInfo.type,
        ticketCode: ticketCode.value,
        promoterCode: promoterCode.value,
        stepType: selectPayType.value,
        nature: 1,
      );

      if (promoterCode.value == "") {
        DSDialog.show(
            titleText: "提示",
            messageText: "您还未填写邀请码，您确定入驻？",
            onConfirm: () {
              /// 直接调起支付
              _payController.paySubmit(
                  model: params,
                  type: BuyType.checkIn,
                  callBack: (value) {
                    if (value) {
                      _userController.getUserInfo();
                      _userController.getMerchantInfo();
                      DSToast.show(text: '提交成功');
                      Get.toNamed<dynamic>(SettlePageKeys.settleInExample);
                    }
                  });
            });
      } else {
        /// 直接调起支付
        _payController.paySubmit(
            model: params,
            type: BuyType.checkIn,
            callBack: (value) {
              if (value) {
                _userController.getUserInfo();
                _userController.getMerchantInfo();
                DSToast.show(text: '提交成功');
                Get.toNamed<dynamic>(SettlePageKeys.settleInExample);
              }
            });
      }
    }
  }

  ///提交支付
  void settlePay() {}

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
