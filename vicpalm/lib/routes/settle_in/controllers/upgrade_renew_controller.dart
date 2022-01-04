import 'dart:convert';
import 'dart:core';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/renew_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/service_request.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_can_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_service_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/resident_function_filter_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/upgrade_renew_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 升级续费控制器
class UpgradeRenewController extends GetxController with UpgradeRenewService {
  ///
  UpgradeRenewController();

  ///
  final _payController = Get.put(PayController());

  ///
  final _userController = Get.find<UserController>();

  ///选择升级续费的企业类型
  final chooseMerchantType = "".obs;

  ///续费资费列表
  final feeRenewList = <FeePayRenewEntity>[].obs;

  ///增值服务
  final feeRenewListMap = <String, Map<String, FeePayCanServicesEntity>>{}.obs;

  ///单独增值服务的资费
  final feeServicesMap = <FeePayInfoList>[].obs;

  ///获取已经购买的增值服务
  final payServiceInfoList = <PayServiceInfoEntity>[].obs;

  ///获取已经购买的增值服务
  final payServiceInfoMap = <String, PayServiceInfoEntity>{}.obs;

  ///选择升级续费的企业类型
  final choosePayMerchantIndex = 0.obs;

  ///功能列表
  final residentFunctionFilter = <String, ResidentFunctionFilterEntity>{}.obs;

  ///
  final promoterCode = "".obs;

  ///
  final promoterController = TextEditingController();

  ///
  final ticketCode = "".obs;

  ///增值服务
  final feePayServicesList = <String, List<FeePayServicesEntity>>{}.obs;

  ///增值服务Map
  final feePayServicesMap = <String, Map<String, FeePayServicesEntity>>{}.obs;

  ///可以买的增值服务
  final feePayCanServicesEntity = <String, List<FeePayCanServicesEntity>>{}.obs;

  /// get

  ///
  final renewUpgradePayInfo = <String, FeePayInfoEntity>{}.obs;

  ///
  final selectPayType = "stepOnlineOnce".obs;

  ///
  final agreement = false.obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  ///初始化
  void init() {
    getRenewFee();
    getPayService();
    getPromoterCode();
  }

  ///提交支付
  void submit() {
    if (_userController.merchantInfo.code == null) {
      DSToast.show(text: '企业信息为空');
      return;
    }
    if (feeRenewList.isEmpty) {
      DSToast.show(text: '资费信息为空，请退出后重新打开刷新页面');
      return;
    }
    if (!agreement.value) {
      DSToast.show(text: '请同意掌创人生工具包服务协议后购买');
      return;
    }
    final merchantType = chooseMerchantType.value;
    final service =
        feePayServicesList[merchantType] ?? <FeePayServicesEntity>[];
    final feeInfo = renewUpgradePayInfo[merchantType] ?? FeePayInfoEntity();
    String promoter = promoterCode.value;
    if (promoter == "") {
      promoter = promoterController.text;
    }
    final params = RenewRequest(
      services: const JsonEncoder().convert(service),
      ticketCode: ticketCode.value,
      promoterCode: promoter,
      type: feeInfo.type,
      merchantType: merchantType,
      stepType: selectPayType.value,
    );

    _payController.paySubmit(
        model: params,
        type: BuyType.renew,
        callBack: (value) {
          if (value) {
            _userController.getUserInfo();
            _userController.getMerchantInfo();
            DSToast.show(text: '购买成功');
            Get.back<dynamic>();

            ///Get.toNamed<dynamic>(GoodsPageKeys.paySuccess)
          }
        });
  }

  ///购买增值服务
  void submitServices() {
    if (feeServicesMap.isEmpty) {
      DSToast.show(text: '请选择需要购买的增值服务');
      return;
    }
    if (!agreement.value) {
      DSToast.show(text: '请同意增值服务协议后购买');
      return;
    }
    final service = <FeePayServicesEntity>[];
    for (int i = 0; i < feeServicesMap.length; i++) {
      final item = feeServicesMap[i];
      final code = item.code ?? "";
      if (code != "") {
        final entity = FeePayServicesEntity();
        entity.code = code;
        entity.ticketCode = item.ticketCode;
        service.add(entity);
      }
    }
    String promoter = promoterCode.value;
    if (promoter == "") {
      promoter = promoterController.text;
    }
    final params = ServiceRequest(
      services: const JsonEncoder().convert(service),
      promoterCode: promoter,
    );
    _payController.paySubmit(
        model: params,
        type: BuyType.service,
        callBack: (value) {
          if (value) {
            _userController.getUserInfo();
            _userController.getMerchantInfo();
            DSToast.show(text: '购买成功');
            Get.back<dynamic>();
          }
        });
  }

  ///
  void getRenewFee() async {
    //续费服务
    final result = await getFeeRenewList();
    if (result.isNotEmpty) {
      feeRenewList(result);

      final mineMerchantType = _userController.merchantInfo.merchantType;

      for (int i = 0; i < result.length; i++) {
        final item = result[i];
        final type = item.merchantType ?? "";
        if (type != "") {
          final mapService =
              feePayServicesList[type] ?? <FeePayServicesEntity>[];
          final payMap = <String, FeePayServicesEntity>{};
          mapService.clear();
          if (type == mineMerchantType) {}
          final defaultSelect = item.defaultSelect;
          if (defaultSelect != null) {
            final payfee = FeePayServicesEntity();
            final code = defaultSelect.code ?? "";
            payfee.code = defaultSelect.code;
            payfee.ticketCode = defaultSelect.ticketCode;
            mapService.add(payfee);
            if (code != "") {
              payMap[code] = payfee;
            }
          }
          if (type != "") {
            feePayServicesList[type] = mapService;
            feePayServicesMap[type] = payMap;
          }
        }
      }
      final merchantType = result[0].merchantType;
      chooseMerchantType(merchantType);
      getResidentInfo(merchantType);

      ///获取资费
      getRenewUpgradePayInfo();

      ///getFeePayCanServicesEntity(result[0].merchantType);
    }
  }

  ///获取对应类型可以购买的增值服务
  void getFeePayCanServicesEntity(String merchantType) async {
    final result = await getCanPayServiceInfoList(merchantType, "merchant");
    if (result.isNotEmpty && merchantType != "") {
      feePayCanServicesEntity[merchantType] = result;

      final map =
          feeRenewListMap[merchantType] ?? <String, FeePayCanServicesEntity>{};
      final servicesMap =
          feePayServicesMap[merchantType] ?? <String, FeePayServicesEntity>{};
      servicesMap.forEach((key, value) {
        for (int i = 0; i < result.length; i++) {
          final item = result[i];
          final code = item.code ?? "";
          if (code == key) {
            item.choose = true;
            map[code] = item;
            final entity = FeePayInfoList();
            entity.ticketCode = item.ticketCode;
            entity.code = item.code;
            if (promoterCode.value != "") {
              entity.fee = item.feep;
            } else {
              entity.fee = item.fee;
            }
            entity.text = item.timeText;
            entity.name = item.name;
            feeServicesMap.add(entity);
          }
        }
      });
      feeRenewListMap[merchantType] = map;
    }
  }

  ///
  void getPayService() async {
    //付费增值服务
    final merchantCode = _userController.userInfo.merchantCode ?? "";
    final payService = await getPayServiceInfoList(merchantCode);

    if (payService.isNotEmpty) {
      payServiceInfoList(payService);
      for (int i = 0; i < payService.length; i++) {
        final item = payService[i];
        final code = payService[i].serviceCode ?? "";
        if (code != "") {
          payServiceInfoMap[code] = item;
        }
      }
    }

    ///入驻入驻的情况添加进去
    if (merchantCode != "") {
      final merchantCheckIn = PayServiceInfoEntity();
      merchantCheckIn.timeST = _userController.merchantInfo.checkInST;
      merchantCheckIn.timeET = _userController.merchantInfo.checkInET;
      merchantCheckIn.timeCheck = 1;
      merchantCheckIn.serviceName = "入驻情况";
      payServiceInfoList.insert(0, merchantCheckIn);
    }
  }

  ///获取资费
  void getRenewUpgradePayInfo() async {
    final result = await getRenewUpgradeInfo(
        chooseMerchantType.value,
        promoterCode.value,
        ticketCode.value,
        feePayServicesList[chooseMerchantType.value] ?? []);
    if (chooseMerchantType.value != "") {
      renewUpgradePayInfo[chooseMerchantType.value] = result;
    }

    ///_renewUpgradePayInfo(result);
  }

  ///获取企业类型信息
  void getResidentInfo(String? merchantType) async {
    //付费增值服务
    if (merchantType != null && merchantType != "") {
      chooseMerchantType.value = merchantType;
      final payService = await getResidentFilterInfo(merchantType);
      if (payService.xList != null && payService.xList!.isNotEmpty) {
        residentFunctionFilter[merchantType] = payService;
      }
      getRenewUpgradePayInfo();

      ///刷新可以购买的增值服务
      getFeePayCanServicesEntity(chooseMerchantType.value);
    }
  }

  ///获取推广员code
  void getPromoterCode() async {
    final userId = _userController.merchantInfo.promoterId;
    final _result =
        await _userController.getUserInfoByIdService(userId: userId!);
    if (_result != null &&
        _result.data != null &&
        _result.data!.promoterCode != null) {
      promoterCode(_result.data!.promoterCode);
    }
  }

  ///选择购买的增值服务
  void selectService(String merchantType, String code, bool choose) {
    final array =
        feeRenewListMap[merchantType] ?? <String, FeePayCanServicesEntity>{};
    final services =
        feePayServicesList[merchantType] ?? <FeePayServicesEntity>[];
    final servicesMap =
        feePayServicesMap[merchantType] ?? <String, FeePayServicesEntity>{};

    final payInfo = renewUpgradePayInfo[merchantType] ?? FeePayInfoEntity();

    final item = array[code];
    if (code != "" && item != null) {
      final entity = servicesMap[code];
      if (entity != null && !choose) {
        servicesMap.remove(code);
      } else if (choose) {
        final entity1 = FeePayServicesEntity();
        entity1.code = item.code;
        entity1.ticketCode = item.ticketCode;
        servicesMap[code] = entity1;
      }
      array[code]!.choose = choose;

      ///加减playlist
      final payList = payInfo.xList ?? <FeePayInfoList>[];
      bool addCode = true;
      for (int i = 0; i < payList.length; i++) {
        final code1 = payList[i].code ?? "";
        if (code1 == code) {
          if (!choose) {
            payList.removeAt(i);
          }
          addCode = false;
          break;
        }
      }
      if (addCode && choose == true) {
        final entity = FeePayInfoList();
        entity.code = item.code;
        entity.ticketCode = item.ticketCode;
        if (promoterCode.value != "") {
          entity.fee = item.feep;
        } else {
          entity.fee = item.fee;
        }
        entity.text = item.timeText;
        entity.name = item.name;
        payList.add(entity);
      }
      renewUpgradePayInfo[merchantType] = payInfo;
    }

    feeRenewListMap[merchantType] = array;
    feePayServicesMap[merchantType] = servicesMap;
    services.clear();

    servicesMap.forEach((key, value) {
      services.add(value);
    });
    feePayServicesList[merchantType] = services;
  }

  ///计算费率
  void dealFeed(FeePayCanServicesEntity item, String code, bool choose) {
    ///加减playlist
    bool addCode = true;
    for (int i = 0; i < feeServicesMap.length; i++) {
      final code1 = feeServicesMap[i].code ?? "";
      if (code1 == code) {
        if (!choose) {
          feeServicesMap.removeAt(i);
        }
        addCode = false;
        break;
      }
    }
    if (addCode && choose == true) {
      final entity = FeePayInfoList();
      entity.code = item.code;
      entity.ticketCode = item.ticketCode;
      if (promoterCode.value != "") {
        entity.fee = item.feep;
      } else {
        entity.fee = item.fee;
      }
      entity.text = item.timeText;
      entity.name = item.name;
      feeServicesMap.add(entity);
    }
  }

  ///注销企业
  void logoutMerchant() async {
    final result = await cancelMerchant();
    if (result) {
      DSToast.show(text: '企业注销成功');
      _userController.refresh();

      /// 退出
      Get.until((route) {
        return Get.currentRoute == HomePageKeys.home;
      });
    } else {
      DSToast.show(text: '企业注销失败');
    }
  }
}
