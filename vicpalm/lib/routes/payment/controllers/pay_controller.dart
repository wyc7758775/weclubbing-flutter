import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/bankcark_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/trading_channel_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/services/pay_service.dart';
import 'package:fluwx/fluwx.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 购买类型
///
/// * 参数
///
/// * [BuyType.product] 商品支付
/// * [BuyType.shopping] 购物车支付
/// * [BuyType.checkIn] 入驻支付
/// * [BuyType.checkInClerk365]
/// * [BuyType.renew] 续费支付
/// * [BuyType.upgrade] 升级支付
/// * [BuyType.service] 增值服务
/// * [BuyType.merchantStep] 入驻分步支付
/// * [BuyType.userPay] 电子签章支付
/// * [BuyType.merchantTypeBuy]
/// * [BuyType.gift] 直播礼物
/// * [BuyType.agentLevel] 推广升级支付
/// * [BuyType.memberRecharge] 会员充值支付
/// * [BuyType.redEnvelope] 红包支付
enum BuyType {
  /// 商品支付
  product,

  /// 购物车支付
  shopping,

  /// 入驻支付
  checkIn,

  ///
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

  ///
  merchantTypeBuy,

  /// 直播礼物
  gift,

  /// 推广升级支付
  agentLevel,

  /// 会员充值支付
  memberRecharge,

  /// 红包支付
  redEnvelope,
}

/// 控制器
class PayController extends GetxController with PayService {
  /// 构造
  PayController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  void init() {
    weChatResponseEventHandler.listen((res) {
      if (res is WeChatPaymentResponse) {
        // do something here
        print('print 21:26: ${res}');
      }
    });
  }

  /// 开放通道
  final _tradingChannel = TradingChannelResponseData().obs;

  /// 获取开放通道
  TradingChannelResponseData get tradingChannel => _tradingChannel.value;

  /// 设置开放通道
  set tradingChannel(TradingChannelResponseData value) {
    _tradingChannel(value);
  }

  /// 个人银行卡列表
  final _bankcardList = <BankcarkListResponseData>[].obs;

  /// 获取个人银行卡列表
  List<BankcarkListResponseData> get bankcardList => _bankcardList;

  /// 设置个人银行卡列表
  set bankcardList(List<BankcarkListResponseData> value) {
    _bankcardList(value);
  }

  /// 现在选择的下标
  final _currentIndex = 0.obs;

  /// 获取下标
  int get currentIndex => _currentIndex.value;

  /// 设置下标
  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 支付通道
  final _selectPay = "".obs;

  ///
  String get selectPay => _selectPay.value;

  ///
  set selectPay(String value) {
    _selectPay(value);
  }

  /// 第三栏筛选列表
  final methodList = <dynamic>[
    {
      "dataList": [
        {"value": "商务名片", "params": "business"},
      ],
      "index": -1,
    },
    {
      "dataList": [""],
      "index": -1,
    },
  ].obs;

  /// 获取开放交易通道
  void getTradingChannels() async {
    getTradingChannel().then((value) {
      if (value != null) {
        _tradingChannel(value);

        /// 设置支付通道
        if (value.weixinApp ?? false) {
          selectPay = "WEIXIN_APP";
        } else if (value.weixinApp2 ?? false) {
          selectPay = "WEIXIN_APP2";
        } else if (value.weixinApp3 ?? false) {
          selectPay = "WEIXIN_APP3";
        } else if (value.alipayH5 ?? false) {
          selectPay = "ALIPAY_H5";
        } else if (value.alipayNative ?? false) {
          selectPay = "ALIPAY_NATIVE";
        }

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
      methodList[1]["dataList"] = _result;
      methodList.assignAll(methodList.toList());

      _bankcardList(_result);
    }
  }

  /// 微信注册
  Future<void> initFluWx() async {
    await registerWxApi(
      appId: AppConfig.wxAppId,
      universalLink: AppConfig.wxUniversalLink,
    );
    // await registerWxApi(
    //   appId: "wxfacdcced5e6aac33",
    //   universalLink:
    //       "https://rw-universal-links-starter.herokuapp.com/xx.html/",
    // );
  }

  /// 微信注册
  Future<void> payProduct() async {
    await registerWxApi(
      appId: AppConfig.wxAppId,
      universalLink: AppConfig.wxUniversalLink,
    );
  }

  /// 提交支付, 传类型和参数
  ///
  /// * [selectType] 判断是什么支付类型, 第三方支付, 银行卡支付
  void paySubmit({
    String? selectType,
    BuyType? type = BuyType.product,
  }) {
    if (!selectPay.isNotEmpty) {
      DSToast.show(text: "暂无可用支付通道");
      return;
    }

    if (selectType == null) {
      DSToast.show(text: "请选择支付方式");
      return;
    }

    if (selectType == "third") {
      /// ******************
      /// 第三方支付
      /// ******************

      switch (selectPay) {
        case "WEIXIN_APP2":
          break;
        case "WEIXIN_APP3":
          if (type == BuyType.product) {
            productPay(
              orderCode: "211019228027",
              openId: "openId",
              appId: "appId",
              frpCode: selectPay,
            ).then((value) {
              if (value != null) {
                jumpLaunchWeChatMiniProgram(item: value);
              }
            });
          } else if (type == BuyType.shopping) {
          } else if (type == BuyType.checkIn) {
          } else if (type == BuyType.checkInClerk365) {
          } else if (type == BuyType.renew) {
          } else if (type == BuyType.upgrade) {
          } else if (type == BuyType.service) {
          } else if (type == BuyType.merchantStep) {
          } else if (type == BuyType.userPay) {
          } else if (type == BuyType.merchantTypeBuy) {
          } else if (type == BuyType.gift) {
          } else if (type == BuyType.agentLevel) {
          } else if (type == BuyType.memberRecharge) {
          } else if (type == BuyType.redEnvelope) {}
          break;
        case "WEIXIN_APP":
        case "ALIPAY_H5":
        case "ALIPAY_NATIVE":
        default:
          DSToast.show(text: "暂无可用支付通道!");
      }
    } else if (selectType == "card") {
      /// ******************
      /// 银行卡支付
      /// ******************

      if (type == BuyType.product) {
        productPay(
          orderCode: "211019228027",
          openId: "openId",
          appId: "appId",
          frpCode: "BANK",
        ).then((value) {
          if (value != null) {}
        });
      } else if (type == BuyType.shopping) {
      } else if (type == BuyType.checkIn) {
      } else if (type == BuyType.checkInClerk365) {
      } else if (type == BuyType.renew) {
      } else if (type == BuyType.upgrade) {
      } else if (type == BuyType.service) {
      } else if (type == BuyType.merchantStep) {
      } else if (type == BuyType.userPay) {
      } else if (type == BuyType.merchantTypeBuy) {
      } else if (type == BuyType.gift) {
      } else if (type == BuyType.agentLevel) {
      } else if (type == BuyType.memberRecharge) {
      } else if (type == BuyType.redEnvelope) {}
    } else if (selectType == "unionPay") {
      /// ******************
      /// 银联支付
      /// ******************
    }
  }

  /// 拉起小程序
  void jumpLaunchWeChatMiniProgram({
    required PayResponseData item,
  }) async {
    if (item.params != null &&
        item.params!.originalId != null &&
        item.params!.rcResult != null) {
      final username = item.params!.originalId!;
      final rcResult = item.params!.rcResult;
      await initFluWx();
      isWeChatInstalled.then((isInstall) {
        if (isInstall) {
          launchWeChatMiniProgram(
            username: username,
            path: "pages/payIndex/payIndex?rc_result=$rcResult",
          ).then((value) {
            if (value) {
              print('print 23:01: ${value}');
            }
          });
        } else {
          DSToast.show(text: "请先安装微信!");
        }
      });
    }
  }

  /// 提交
  void submitCardSuccess({
    required PayResponseData item,
  }) {
    if (item.orderNo != null && item.orderType != null) {
      final orderCode = item.orderNo!;
      final orderType = item.orderType!;
      getBankSms(
        orderCode: orderCode,
        orderType: orderType,
        payerName: "payerName",
        payerCardNo: "payerCardNo",
        payerBankCardNo: "payerBankCardNo",
        payerMobile: "payerMobile",
      );
    }
  }
}
