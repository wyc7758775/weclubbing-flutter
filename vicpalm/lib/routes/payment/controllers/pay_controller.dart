import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/bankcark_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/check_in_clerk_365_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/check_in_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/gift_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/member_recharge_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/order_batch_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/product_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/renew_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/shopping_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/sms_popup_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/sms_popup_page.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/services/pay_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluwx/fluwx.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 购买类型
///
/// * 参数
///
/// * [BuyType.product] 商品支付
/// * [BuyType.shopping] 购物车支付
/// * [BuyType.checkIn] 入驻支付
/// * [BuyType.checkInClerk365] 365名片企业入驻
/// * [BuyType.renew] 续费支付
/// * [BuyType.upgrade] 升级支付
/// * [BuyType.service] 增值服务
/// * [BuyType.merchantStep] 入驻分步支付
/// * [BuyType.userPay] 电子签章支付
/// * [BuyType.merchantTypeBuy] 企业购买服务
/// * [BuyType.gift] 直播礼物
/// * [BuyType.agentLevel] 推广升级支付
/// * [BuyType.memberRecharge] 会员充值支付
/// * [BuyType.redEnvelope] 红包支付
/// * [BuyType.orderBatch] 订单合并支付
enum BuyType {
  /// 商品支付
  product,

  /// 购物车支付
  shopping,

  /// 入驻支付
  checkIn,

  /// 365名片企业入驻
  checkInClerk365,

  /// 续费支付
  renew,

  /// 升级支付
  upgrade,

  /// 增值服务
  service,

  /// 入驻分步支付
  merchantStep,

  /// 电子签章支付
  userPay,

  /// 企业购买服务
  merchantTypeBuy,

  /// 直播礼物
  gift,

  /// 推广升级支付
  agentLevel,

  /// 会员充值支付
  memberRecharge,

  /// 红包支付
  redEnvelope,

  /// 订单合并支付
  orderBatch
}

/// 控制器
class PayController extends GetxController with PayService {
  ///用户控制器
  final _userController = Get.find<UserController>();

  /// 构造
  PayController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 定时器
  Timer? _timer;

  /// 初始化
  void init() {
    getTradingChannels();
    weChatResponseEventHandler.listen((res) {
      if (res is WeChatPaymentResponse) {
        // do something here
        // print('print 21:26: ${res}');
      }
    });
  }

  /// 现在选择的下标
  final _currentIndex = (-1).obs;

  /// 获取下标
  int get currentIndex => _currentIndex.value;

  /// 设置下标
  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 内部订单编号
  final _orderCode = "".obs;

  /// 获取内部订单编号
  String get orderCode => _orderCode.value;

  /// 设置内部订单编号
  set orderCode(String value) {
    _orderCode(value);
  }

  /// 内部订单类型
  final _orderType = "".obs;

  /// 获取内部订单类型
  String get orderType => _orderType.value;

  /// 设置内部订单类型
  set orderType(String value) {
    _orderType(value);
  }

  /// 内部保存类型
  BuyType? internalType;

  /// 内部保存请求model
  dynamic internalModel;

  /// 是否重复请求短信
  int isRedundant = 0;

  /// 弹窗数据源
  final _smsPopupModelData = SmsPopupModel(
    orderCode: '',
    payerName: '',
    payerCardNo: '',
    orderType: '',
    payerMobile: '',
    bankName: '',
    amount: '',
    payerBankCardNo: '',
  ).obs;

  /// 获取弹窗数据源
  SmsPopupModel get smsPopupModelData => _smsPopupModelData.value;

  /// 设置弹窗数据源
  set smsPopupModelData(SmsPopupModel value) {
    _smsPopupModelData(value);
  }

  /// 支付回调
  Function(bool result)? payBack;

  /// 输入框控制器，一般用于获取文本、修改文本等
  final TextEditingController inputController = TextEditingController();

  /// 输入框控制器，用于测试
  final TextEditingController testInputController = TextEditingController();

  /// 第三栏筛选列表
  final methodList = <dynamic>[
    {
      "mark": "第三方支付",
      "dataList": <Map<String, String>>[],
      "isShow": true,
      "index": -1,
    },
    {
      "mark": "银行卡支付",
      "dataList": <Map<String, dynamic>>[],
      "isShow": true,
      "index": -1,
    },
  ].obs;

  /// 获取开放交易通道
  void getTradingChannels() async {
    getTradingChannel().then((value) {
      if (value != null) {
        final temp = <Map<String, String>>[];

        /// 设置支付通道
        if (value.weixinApp ?? false) {
          temp.add({
            "value": "微信支付",
            "icon": "assets/images/payment/icon_WeChat.png",
            "params": "",
            "type": "WEIXIN_APP",
          });
        } else if (value.weixinApp2 ?? false) {
          temp.add({
            "value": "微信支付",
            "icon": "assets/images/payment/icon_WeChat.png",
            "params": "",
            "type": "WEIXIN_APP2",
          });
        } else if (value.weixinApp3 ?? false) {
          temp.add({
            "value": "微信支付",
            "icon": "assets/images/payment/icon_WeChat.png",
            "params": "",
            "type": "WEIXIN_APP3",
          });
        } else if (value.alipayH5 ?? false) {
          temp.add({
            "value": "支付宝",
            "icon": "assets/images/payment/icon_WeChat.png",
            "params": "",
            "type": "ALIPAY_H5",
          });
        } else if (value.alipayNative ?? false) {
          temp.add({
            "value": "支付宝",
            "icon": "assets/images/payment/icon_WeChat.png",
            "params": "",
            "type": "ALIPAY_NATIVE",
          });
        }

        /// 判断是否已开通了银行卡通道
        if (value.bANK != null && !value.bANK!) {
          methodList[1]["isShow"] = false;
        }

        /// 判断是否有第三方支付通道, 没有则都不显示
        if (temp.isNotEmpty) {
          methodList[0]["dataList"] = temp;
          methodList[0]["index"] = 0;
          _currentIndex(0);
        } else {
          methodList[0]["isShow"] = false;
        }

        methodList.assignAll(methodList.toList());

        if (value.bANK ?? false) {
          getBankcardLists();
        }
      }
    });
  }

  /// 获取个人银行卡列表
  void getBankcardLists() async {
    final _result = await getBankcardList();

    if (_result.isNotEmpty) {
      final temp = <Map<String, dynamic>>[];
      for (final item in _result) {
        /// 银行卡后四位
        var bankCard = "";

        if ((item.bankCard ?? "").length > 4) {
          bankCard = "(${item.bankCard!.substring(item.bankCard!.length - 4)})";
        }

        /// 添加进临时变量
        temp.add(<String, dynamic>{
          "value": "${item.bank ?? ""}$bankCard",
          "icon": "assets/images/payment/icon_after_sales.png",
          "params": item,
          "type": "BANK",
        });
      }

      /// 判断第三方是否已经有默认选项
      final thirdIsShow = methodList[0]["isShow"] as bool;

      if (!thirdIsShow) {
        if (temp.isNotEmpty) {
          _currentIndex(1);
        }
      }

      methodList[1]["dataList"] = temp;
      methodList[1]["index"] = 0;
      methodList.assignAll(methodList.toList());
    }
  }

  /// 处理切换下标
  void handleSwitchIndex({
    required int typeIndex,

    /// 方式下标
    required int arrayIndex,
  }) {
    _currentIndex(typeIndex);

    /// 切换对应项下标
    methodList[typeIndex]["index"] = arrayIndex;

    /// 刷新列表
    methodList.assignAll(methodList.toList());
  }

  /// 微信注册
  Future<void> initFluWx() async {
    await registerWxApi(
      appId: AppConfig.wxAppId,
      universalLink: AppConfig.wxUniversalLink,
    );
  }

  /// 提交支付, 传类型和参数
  ///
  /// * [type] 购买类型
  /// * [model] 对应的请求model类
  /// * [callBack] 回调函数
  void paySubmit({
    required BuyType type,
    required dynamic model,
    Function(bool result)? callBack,
  }) async {
    /// 设置内部类型
    internalType = type;

    /// 设置内部请求model
    internalModel = model;

    /// 如果现在的下标为-1的话,则表示无支付通道
    if (currentIndex == -1) {
      DSToast.show(text: "暂无可用支付通道");
      return;
    }

    payBack = callBack;

    /// 支付通道
    final selectPay = methodList[currentIndex]["dataList"]
            [methodList[currentIndex]["index"]]["type"]
        .toString();

    if (internalType == BuyType.product) {
      final temp = internalModel as ProductRequest;
      temp.frpCode = selectPay;

      /// 判断订单是否存在
      assert(temp.orderCode != null && temp.orderCode!.isNotEmpty);

      /// 判断支付通道是否存在
      assert(temp.frpCode != null && temp.frpCode!.isNotEmpty);

      if ((temp.frpCode ?? "").isEmpty) {
        DSToast.show(text: "frpCode为空, 暂无可用支付通道");
        return;
      }
      productPay(
        model: temp,
      ).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
    } else if (internalType == BuyType.shopping) {
      ///购物车
      final temp = model as ShoppingRequest;
      temp.frpCode = selectPay;

      /// 判断支付通道是否存在
      assert(temp.frpCode != null && temp.frpCode!.isNotEmpty);

      if ((temp.frpCode ?? "").isEmpty) {
        DSToast.show(text: "frpCode为空, 暂无可用支付通道");
        return;
      }
      shoppingPay(
        model: temp,
      ).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
    } else if (internalType == BuyType.checkIn) {
      final temp = model as CheckInRequest;
      temp.frpCode = selectPay;
      checkInPay(model: temp).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
    } else if (internalType == BuyType.checkInClerk365) {
      final temp = model as CheckInClerk365Request;
      temp.frpCode = selectPay;
      checkInClerk365Pay(model: temp).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
    } else if (internalType == BuyType.renew) {
      final temp = model as RenewRequest;
      temp.frpCode = selectPay;
      renewPay(model: temp).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
    } else if (internalType == BuyType.upgrade) {
    } else if (internalType == BuyType.service) {
    } else if (internalType == BuyType.merchantStep) {
    } else if (internalType == BuyType.userPay) {
    } else if (internalType == BuyType.merchantTypeBuy) {
    } else if (internalType == BuyType.gift) {
      final temp = internalModel as GiftRequest;
      temp.frpCode = selectPay;

      /// 判断支付通道是否存在
      assert(temp.frpCode != null && temp.frpCode!.isNotEmpty);

      if ((temp.frpCode ?? "").isEmpty) {
        DSToast.show(text: "frpCode为空, 暂无可用支付通道");
        return;
      }
      giftPay(
        model: temp,
      ).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
    } else if (internalType == BuyType.agentLevel) {
    } else if (internalType == BuyType.memberRecharge) {
// <<<<<<< HEAD

      final temp = internalModel as MemberRechargeRequest;
      temp.frpCode = selectPay;

      /// 判断支付通道是否存在
      assert(temp.frpCode != null && temp.frpCode!.isNotEmpty);

      /// 判断支付通道是否存在
      assert(temp.merchantCode != null && temp.merchantCode!.isNotEmpty);

      /// 判断支付通道是否存在
      assert(temp.channel != null && temp.channel!.isNotEmpty);

      /// 判断支付通道是否存在
      assert(temp.amount != null);

      /// 判断支付通道是否存在
      // assert(temp.couponCode != null && temp.couponCode!.isNotEmpty);
      /// 判断支付通道是否存在
      // assert(temp.bankCard != null && temp.bankCard!.isNotEmpty);

      if ((temp.frpCode ?? "").isEmpty) {
        DSToast.show(text: "frpCode为空, 暂无可用支付通道");
        return;
      }

      memberRechargePay(
        model: temp,
      ).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
// =======
    } else if (internalType == BuyType.redEnvelope) {
    } else if (internalType == BuyType.orderBatch) {
      final temp = internalModel as OrderBatchRequest;
      assert(temp.orderCodes != '');
      temp.frpCode = selectPay;
      assert(temp.frpCode != null && temp.frpCode!.isNotEmpty);
      final loadingFn = DSToast.show(type: DSToastType.loading);
      getBatchPayInfo(
        params: temp,
// >>>>>>> 63e6e1c7ce284c4742cda3653b7aaa1c23173ed6
      ).then((value) {
        if (value != null) {
          judgeThirdOrBankType(item: value);
        }
      });
// <<<<<<< HEAD

    } else if (internalType == BuyType.redEnvelope) {}
// =======
//       await loadingFn();
//     }
// >>>>>>> 63e6e1c7ce284c4742cda3653b7aaa1c23173ed6

    // if (selectType == "third") {
    //   /// ******************
    //   /// 第三方支付
    //   /// ******************
    //
    //   switch (selectPay) {
    //     case "WEIXIN_APP2":
    //       break;
    //     case "WEIXIN_APP3":
    //       if (type == BuyType.product) {
    //         productPay(
    //           orderCode: "211020159701", //211020092428// 211020099109
    //           openId: "openId",
    //           appId: "appId",
    //           frpCode: selectPay,
    //         ).then((value) {
    //           if (value != null) {
    //             jumpLaunchWeChatMiniProgram(item: value);
    //           }
    //         });
    //       } else if (type == BuyType.shopping) {
    //       } else if (type == BuyType.checkIn) {
    //       } else if (type == BuyType.checkInClerk365) {
    //       } else if (type == BuyType.renew) {
    //       } else if (type == BuyType.upgrade) {
    //       } else if (type == BuyType.service) {
    //       } else if (type == BuyType.merchantStep) {
    //       } else if (type == BuyType.userPay) {
    //       } else if (type == BuyType.merchantTypeBuy) {
    //       } else if (type == BuyType.gift) {
    //       } else if (type == BuyType.agentLevel) {
    //       } else if (type == BuyType.memberRecharge) {
    //       } else if (type == BuyType.redEnvelope) {}
    //       break;
    //     case "WEIXIN_APP":
    //     case "ALIPAY_H5":
    //     case "ALIPAY_NATIVE":
    //     default:
    //       DSToast.show(text: "暂无可用支付通道!");
    //   }
    // } else if (selectType == "card") {
    //   /// ******************
    //   /// 银行卡支付
    //   /// ******************
    //
    //   if (type == BuyType.product) {
    //     productPay(
    //       orderCode: "211020162130", //211020092428// 211020099109
    //       openId: "openId",
    //       appId: "appId",
    //       frpCode: "BANK",
    //     ).then((value) {
    //       if (value != null) {
    //         submitCardSuccess(item: value);
    //       }
    //     });
    //   } else if (type == BuyType.shopping) {
    //   } else if (type == BuyType.checkIn) {
    //   } else if (type == BuyType.checkInClerk365) {
    //   } else if (type == BuyType.renew) {
    //   } else if (type == BuyType.upgrade) {
    //   } else if (type == BuyType.service) {
    //   } else if (type == BuyType.merchantStep) {
    //   } else if (type == BuyType.userPay) {
    //   } else if (type == BuyType.merchantTypeBuy) {
    //   } else if (type == BuyType.gift) {
    //   } else if (type == BuyType.agentLevel) {
    //   } else if (type == BuyType.memberRecharge) {
    //   } else if (type == BuyType.redEnvelope) {}
    // } else if (selectType == "unionPay") {
    //   /// ******************
    //   /// 银联支付
    //   /// ******************
    // }
  }

  /// 判断是第三方支付还是银行卡类型
  void judgeThirdOrBankType({
    required PayResponseData item,
  }) {
    if (currentIndex == 0) {
      jumpLaunchWeChatMiniProgram(item: item);
    } else if (currentIndex == 1) {
      getSms(item: item);
    }
  }

  /// 拉起小程序
  void jumpLaunchWeChatMiniProgram({
    required PayResponseData item,
  }) async {
    if (item.needPay != null && !item.needPay!) {
      DSToast.show(text: "免支付模式,支付已完成");
      if (payBack != null) {
        payBack!(true);
        payBack = null;
      }
      return;
    }

    if (item.orderNo != null &&
        item.orderType != null &&
        item.params != null &&
        item.params!.originalId != null &&
        item.params!.rcResult != null) {
      orderType = item.orderType!;
      orderCode = item.orderNo!;

      final username = item.params!.originalId!;
      final rcResult = item.params!.rcResult;

      /// 注册微信
      await initFluWx();

      /// 判断微信是否已经安装
      isWeChatInstalled.then((isInstall) {
        if (isInstall) {
          launchWeChatMiniProgram(
            username: username,
            path: "pages/payIndex/payIndex?rc_result=$rcResult",
          ).then((value) {
            if (value) {
              pollOrderState();
            }
          });
        } else {
          DSToast.show(text: "请先安装微信!");
        }
      });
    }
  }

  /// 提交
  void getSms({
    required PayResponseData item,
  }) {
    if (item.needPay != null && !item.needPay!) {
      DSToast.show(text: "免支付模式,支付已完成");
      if (payBack != null) {
        payBack!(true);
        payBack = null;
      }
      return;
    }

    if (item.orderNo != null && item.orderType != null && item.amount != null) {
      /// 设置全局的订单编号和订单类型
      orderType = item.orderType!;
      orderCode = item.orderNo!;

      if (currentIndex != 1) {
        DSToast.show(text: "数据错误,请联系管理员");
        return;
      }

      /// 银行卡数据
      final bankcardData = methodList[currentIndex]["dataList"]
              [methodList[currentIndex]["index"]]["params"]
          as BankcarkListResponseData;

      /// 银行卡名字
      final bankName = methodList[currentIndex]["dataList"]
              [methodList[currentIndex]["index"]]["value"]
          .toString();

      /// 银行卡图标
      final bankIcon = methodList[currentIndex]["dataList"]
              [methodList[currentIndex]["index"]]["icon"]
          .toString();

      if (bankcardData.name == null ||
          bankcardData.idCard == null ||
          bankcardData.bankCard == null ||
          bankcardData.phone == null) {
        DSToast.show(text: "银行卡数据错误,请联系管理员");
        return;
      }

      /// 短信弹窗数据
      final smsPopupModel = SmsPopupModel(
        orderType: orderType,
        orderCode: orderCode,
        payerCardNo: bankcardData.idCard!,
        payerName: bankcardData.name!,
        payerBankCardNo: bankcardData.bankCard!,
        payerMobile: bankcardData.phone!,
        bankName: bankName,
        amount: item.amount!,
        icon: bankIcon,
      );

      /// 设置弹窗数据源
      _smsPopupModelData(smsPopupModel);

      /// 弹出短信验证窗口
      void showSmsWindow() {
        SmsPopup.show(
          data: smsPopupModel,
          result: (value) {
            if (value) {
              isRedundant = 0;
              pollOrderState();
            }
          },
          getSmsTap: () {
            print('print 11:34: }');
            isRedundant = isRedundant + 1;
            paySubmit(type: internalType!, model: internalModel);
          },
        );
      }

      getBankSms(
        orderCode: item.orderNo!,
        orderType: item.orderType!,
        payerName: bankcardData.name!,
        payerCardNo: bankcardData.idCard!,
        payerBankCardNo: bankcardData.bankCard!,
        payerMobile: bankcardData.phone!,
      ).then((value) {
        if (value != null) {
          if (value.params != null &&
              value.params!.raStatus != null &&
              value.params!.raStatus == "100") {
            /// 弹出短信输入窗口
            if (isRedundant == 0) {
              showSmsWindow();
            }
          }
        }
      });
    }
  }

  /// 轮询订单状态
  void pollOrderState() {
    if (orderType.isEmpty || orderCode.isEmpty) {
      DSToast.show(text: "订单类型错误或订单编号错误");
      return;
    }

    if (_timer != null && _timer!.isActive) {
      _timer!.cancel();
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (t) async {
      try {
        if (orderType == "pay_package") {
          getPayPackage(code: orderCode).then((value) {
            if (value != null) {
              if (value.status == 2) {
                _timer!.cancel();
                DSToast.show(text: "支付成功");
                if (payBack != null) {
                  payBack!(true);
                  payBack = null;
                }
              } else if (value.status == 3) {
                _timer!.cancel();
                DSToast.show(text: (value.result ?? "支付失败").toString());
                if (payBack != null) {
                  payBack!(false);
                  payBack = null;
                }
              }
            }
          });
        } else if (orderType == "user_settlement") {
          getSettlementInfo(code: orderCode).then((value) {
            if (value != null) {
              if (value.status == 4) {
                _timer!.cancel();
                DSToast.show(text: "支付成功");
                if (payBack != null) {
                  payBack!(true);
                  payBack = null;
                }
              } else if (value.status == 5) {
                _timer!.cancel();
                DSToast.show(text: (value.result ?? "支付失败").toString());
                if (payBack != null) {
                  payBack!(false);
                  payBack = null;
                }
              }
            }
          });
        }
      } catch (e) {
        Logger().debug('pollOrderState', error: e);
      }
    });
  }

  @override
  void dispose() {
    if (_timer != null && _timer!.isActive) {
      _timer!.cancel();
    }
    super.dispose();
  }
}
